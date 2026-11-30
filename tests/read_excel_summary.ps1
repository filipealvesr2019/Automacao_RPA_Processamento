$path = "g:\\automação RPA vaga\\Automacao_RPA_Processamento\\Data\\Input\\Pedidos_Input.xlsx"
$excel = New-Object -ComObject Excel.Application
$excel.Visible = $false
$wb = $excel.Workbooks.Open($path)
$ws = $wb.Worksheets.Item(1)
$used = $ws.UsedRange
$rowCount = $used.Rows.Count
$colCount = $used.Columns.Count
$headers = @()
for ($c=1; $c -le $colCount; $c++) {
    $headers += $ws.Cells.Item(1,$c).Value2
}
$dataRows = $rowCount - 1
$sample = @()
for ($r=2; $r -le [Math]::Min($rowCount,6); $r++) {
    $row = @{}
    for ($c=1; $c -le $colCount; $c++) {
        $row[$headers[$c-1]] = $ws.Cells.Item($r,$c).Value2
    }
    $sample += $row
}
$qtyCol = $headers | Where-Object { $_ -match '(?i)quant' }
$obj = [pscustomobject]@{
    Sheet = $ws.Name
    Columns = $headers
    QuantityColumn = $qtyCol
    TotalRows = $dataRows
    SampleRows = $sample
}
$obj | ConvertTo-Json -Depth 5
$wb.Close($false)
$excel.Quit()
