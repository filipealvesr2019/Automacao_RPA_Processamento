$outputPath = "g:\\automação RPA vaga\\Automacao_RPA_Processamento\\Data\\Input\\Pedidos_Input_300.xlsx"
$excel = New-Object -ComObject Excel.Application
$excel.Visible = $false
$wb = $excel.Workbooks.Add()
$ws = $wb.Worksheets.Item(1)
# Header
$headers = @('ID_Pedido','Nome_Cliente','Produto','Quantidade','Valor_Unitario','Status_Origem')
for($c=1;$c -le $headers.Count;$c++){
    $ws.Cells.Item(1,$c).Value2 = $headers[$c-1]
}
# Sample data arrays
$clientes = @('Metalúrgica Silva Ltda','Construtora Horizonte SA','Auto Peças Brasil','Al','Logística Express','Distribuidora Nordeste','Tech Solutions','Bela Vista Ltda','Indústria Alfa','Vendas Rapidex')
$produtos = @('Cabo de Aço Galvanizado 10mm','Viga Metálica W200','Filtro de Ar Industrial','Parafuso Sextavado M12','Palete de Madeira PBR','Tubo PVC 2"','Motor Elétrico 5HP','Borracha de Vedação','Placa de Circuito','Câmera de Segurança')
$status = @('Aberto','Aprovado','Cancelado','Em Processamento','Concluído')
$rand = New-Object System.Random
for($i=1;$i -le 300;$i++){
    $id = "PED-{0:D4}" -f $i
    $nome = $clientes[$rand.Next(0,$clientes.Length)]
    $produto = $produtos[$rand.Next(0,$produtos.Length)]
    $quant = $rand.Next(0,101) # 0-100
    $valor = [Math]::Round($rand.NextDouble()*2000,2)
    $stat = $status[$rand.Next(0,$status.Length)]
    $row = $i+1
    $ws.Cells.Item($row,1).Value2 = $id
    $ws.Cells.Item($row,2).Value2 = $nome
    $ws.Cells.Item($row,3).Value2 = $produto
    $ws.Cells.Item($row,4).Value2 = [string]$quant
    $ws.Cells.Item($row,5).Value2 = [string]$valor
    $ws.Cells.Item($row,6).Value2 = $stat
}
$wb.SaveAs($outputPath)
$wb.Close()
$excel.Quit()
