$outputPath = "g:\\automação RPA vaga\\Automacao_RPA_Processamento\\tests\\Pedidos_Input_300.csv"
$rand = New-Object System.Random
$clientes = @('Metalúrgica Silva Ltda','Construtora Horizonte SA','Auto Peças Brasil','Al','Logística Express','Distribuidora Nordeste','Tech Solutions','Bela Vista Ltda','Indústria Alfa','Vendas Rapidex')
$produtos = @('Cabo de Aço Galvanizado 10mm','Viga Metálica W200','Filtro de Ar Industrial','Parafuso Sextavado M12','Palete de Madeira PBR','Tubo PVC 2"','Motor Elétrico 5HP','Borracha de Vedação','Placa de Circuito','Câmera de Segurança')
$status = @('Aberto','Aprovado','Cancelado','Em Processamento','Concluído')
"ID_Pedido,Nome_Cliente,Produto,Quantidade,Valor_Unitario,Status_Origem" | Out-File -FilePath $outputPath -Encoding utf8
for($i=1;$i -le 300;$i++){
    $id = "PED-{0:D4}" -f $i
    $nome = $clientes[$rand.Next(0,$clientes.Length)]
    $produto = $produtos[$rand.Next(0,$produtos.Length)]
    $quant = $rand.Next(0,101)
    $valor = [Math]::Round($rand.NextDouble()*2000,2)
    $stat = $status[$rand.Next(0,$status.Length)]
    $line = "$id,$nome,$produto,$quant,$valor,$stat"
    $line | Out-File -FilePath $outputPath -Append -Encoding utf8
}
