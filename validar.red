Red [ ]

validarData:
[

	dataInvalida: false

	numeros: charset "0123456789"

	case
	[
		parse mesNasc/text [some numeros end]
			[mesValidar: to-integer mesNasc/text]
		not parse mesNasc/text [some numeros end]
			[mesValidar: 13]
		mesNasc/text = ""
			[mesValidar: 0]
	]

	case
	[
		parse anoNasc/text [some numeros end]
			[anoValidar: to-integer anoNasc/text]
		not parse anoNasc/text [some numeros end]
			[anoValidar: now/year + 1]
		anoNasc/text = ""
			[anoValidar: 0]
	]

	case
	[
		parse diaNasc/text [some numeros end]
			[
				diaValidar: to-integer diaNasc/text
				do validarDia
			]
		not parse diaNasc/text [some numeros end]
			[diaValidar: 32]
		diaNasc/text = ""
			[diaValidar: 0]
	]

	if
		any
			[
				(mesValidar <  0)
				(mesValidar > 12)
				(anoValidar <  0)
				(anoValidar > now/year)
				(diaValidar <  0)
				(diaValidar > 31)
			]
		[
			dataInvalida: true
		]

	if  dataInvalida = true
	[
		view/flags
			[
				title "Data de nascimento inválida."
				size 500x60
				text "Data de nascimento preenchida incorretamente. Gentileza verificar."
				return
				at 200x30
				button "Entendido" 100x25  bold  font-color 0.128.0
				[
					unview
				]
			] [no-buttons]
	]
]

validarDia:
[

	case
	[
		(mesValidar = 4) and (diaValidar > 30)
			[diaValidar: 32]
		(mesValidar = 6) and (diaValidar > 30)
			[diaValidar: 32]
		(mesValidar = 9) and (diaValidar > 30)
			[diaValidar: 32]
		(mesValidar = 11) and (diaValidar > 30)
			[diaValidar: 32]
		mesValidar = 2
			[do validarDiaFevereiro]
	]
]

validarDiaFevereiro:
[
bissexto: false

either(anoValidar // 4) > 0
[bissexto: false]
[
	either (anoValidar // 100) > 0
	[bissexto: true]
	[if (anoValidar // 400) = 0 [bissexto: true]]
]

case
[
	(bissexto = true) and (diaValidar > 29)
		[diaValidar: 32]
	(bissexto = false) and (diaValidar > 28)
		[diaValidar: 32]
]
]







does validarData_bak:
[
	dataInvalida: false

	case
	[
		anoNasc/data = none
			[
				anoValidar: 0
			]
		not integer? anoNasc/data
			[
				anoValidar: now/year + 1
			]
		integer? anoNasc/data
			[
				anoValidar: anoNasc/data
			]
	]


	if 	any [ anoValidar < 0 anoValidar > now/year] [dataInvalida: true]

	case
	[
		mesNasc/text = none
			[
				mesValidar: 0
			]
		not integer? mesNasc/text
			[
				mesValidar: now/year + 1
			]
		integer? mesNasc/text
			[
				mesValidar: anoNasc/data
			]
	]

	if 	any [ mesValidar < 0 mesValidar > 13] [dataInvalida: true]

	if  dataInvalida = true
	[
		view/flags
			[
				title "Campo de data errado"
				size 500x60
				text "Há algum dado errado em um campo de data. Gentileza verificar."
				return
				at 200x30
				button "Entendido" 100x25  bold  font-color 0.128.0
				[
					unview
					exit
				]
			] [no-buttons]
		]
]

validarAno:
[
	anoInvalido: false

	anoValidar: case
		[
			none? anoNasc/data  0

			not integer? anoNasc/data now/year + 1

			integer?  anoNasc/data
		]



	if 	any [ anoValidar < 0 anoValidar > now/year] [anoInvalido: true]

	if  anoInvalido = true
	[
		view/flags
			[
				title "Campo de data errado"
				size 500x60
				text "Ano preenchido incorretamente. Gentileza verificar."
				return
				at 200x30
				button "Entendido" 100x25  bold  font-color 0.128.0
				[
					unview
					exit
				]
			] [no-buttons]
		]
]

