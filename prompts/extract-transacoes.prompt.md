com base no PDF Carregado, extraia pra min os dados da fatura do cartao me devolva em formato json .
ATENCAO apenas me retorne o JSON
padrao do JSON:
```json
{
  "issuer": "Itaú Uniclass",
  "brand": "Mastercard Black",
  "cards":[
      {
        "last4": "1234",
        "holder": "Joao",
        "domestic_total_brl": 00.00,
        "transactions_domestic": [
          {"date": "dd/mm/aaaa", "merchant": "Name", "amount_brl": 00.00, "category": "SAÚDE", "city": "SAO PAULO"},
        ],
        "international": {
          "transactions": [
            {
              "date":  "dd/mm/aaaa",
              "merchant": "Name",
              "city": "Dublin",
              "currency": "USD",
              "amount_foreign": 00.00,
              "conversion_rate": 00.00,
              "amount_brl": 00.00
            }
          ],
          "iof_brl": 00.00,
          "total_brl_with_iof": 00.00
        }
      }
    ],
    "totals_check": {
      "sum_components": 00.00,
      "invoice_total": 00.00
    }
}
```