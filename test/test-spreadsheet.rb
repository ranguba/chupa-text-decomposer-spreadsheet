class TestSpreadsheet < Test::Unit::TestCase
  include Helper

  def setup
    @decomposer = ChupaText::Decomposers::Spreadsheet.new({})
  end

  def decompose(fixture_name)
    path = Pathname(fixture_path(fixture_name))
    data = ChupaText::InputData.new(path)

    decomposed = []
    @decomposer.decompose(data) do |decomposed_data|
      decomposed << decomposed_data
    end
    decomposed
  end

  sub_test_case("decompose.body") do
    def decompose_body(fixture_name)
      decompose(fixture_name).collect(&:body)
    end

    def test_ods
      assert_equal([<<-SHEET1, <<-SHEET2, <<-SHEET3],
Sheet1 - A1\tSheet1 - B1
Sheet1 - A2\tSheet1 - B2
      SHEET1
Sheet2 - A1\tSheet2 - B1
Sheet2 - A2\tSheet2 - B2
      SHEET2
Sheet3 - A1\tSheet3 - B1
Sheet3 - A2\tSheet3 - B2
      SHEET3
                   decompose_body("ods/multi-sheets.ods"))
    end

    def test_xls
      assert_equal([<<-SHEET1, <<-SHEET2, <<-SHEET3],
Sheet1 - A1\tSheet1 - B1
Sheet1 - A2\tSheet1 - B2
      SHEET1
Sheet2 - A1\tSheet2 - B1
Sheet2 - A2\tSheet2 - B2
      SHEET2
Sheet3 - A1\tSheet3 - B1
Sheet3 - A2\tSheet3 - B2
      SHEET3
                   decompose_body("xls/multi-sheets.xls"))
    end

    def test_xls_broken
      log = capture_log do
        assert_raise_with_message(ChupaText::InvalidDataError,
                                  /<Ole::Storage::FormatError: OLE2 signature is invalid>\z/) do
          decompose_body("xls/broken.xls")
        end
      end
      assert_equal([
                     [
                       :error,
                       "[decomposer][spreadsheet] Invalid format: " +
                       "Ole::Storage::FormatError: OLE2 signature is invalid"
                     ],
                   ],
                   log)
    end

    def test_xlsx
      assert_equal([<<-SHEET1, <<-SHEET2, <<-SHEET3],
Sheet1 - A1\tSheet1 - B1
Sheet1 - A2\tSheet1 - B2
      SHEET1
Sheet2 - A1\tSheet2 - B1
Sheet2 - A2\tSheet2 - B2
      SHEET2
Sheet3 - A1\tSheet3 - B1
Sheet3 - A2\tSheet3 - B2
      SHEET3
                   decompose_body("xlsx/multi-sheets.xlsx"))
    end
  end

  def test_size
    assert_equal([48, 48, 48],
                 decompose("xlsx/multi-sheets.xlsx").collect(&:size))
  end

  def test_attributes
    assert_equal([
                   {
                     name: "Sheet1",
                     digest: "19dc7b308ba1566f47b1290ee5c382db9ac6086c",
                     "first-row": 1,
                     "last-row": 2,
                     "first-column": "A",
                     "last-column": "B",
                   },
                   {
                     name: "Sheet2",
                     digest: "b8bf9a69b83efb75bcf3ed928f43fd33063db06e",
                     "first-row": 1,
                     "last-row": 2,
                     "first-column": "A",
                     "last-column": "B",
                   },
                   {
                     name: "Sheet3",
                     digest: "13b14f0fdd772455664e0a5020fd16cac9fbeac4",
                     "first-row": 1,
                     "last-row": 2,
                     "first-column": "A",
                     "last-column": "B",
                   },
                 ],
                 decompose("xlsx/multi-sheets.xlsx").collect do |data|
                   data.attributes.to_h.compact
                 end)
  end
end
