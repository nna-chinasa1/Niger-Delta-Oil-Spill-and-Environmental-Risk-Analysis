// Query: raw_nosdra
// Standalone Power Query M expression extracted from the workbook.
// Paste the expression below into this query's Advanced Editor.

let
    Source = Csv.Document(File.Contents("C:\PATH\TO\NOSDRA_Oil_Spill_Data.csv"),[Delimiter=",", Columns=42, Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    #"Promoted Headers" = Table.PromoteHeaders(Source, [PromoteAllScalars=true])
in
    #"Promoted Headers"
