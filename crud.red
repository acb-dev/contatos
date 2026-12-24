Red [

 ] 

novo:
[
	eNovo: true
	podeFoto: false
	titulo/text: "Cadastre o novo contato"
	do limpar
	numRegistro/text: to-string do numerar
	chavePrimaria/text: do chavear
	nome/enabled?: true
	do habilitar
]

consultar:
[
	eNovo: false
	do limpar
	preFicha: request-file/title/file/filter "Escolha o contato" %"./reg/" [ "Contatos" "*.ficha"]
	either not none? preFicha
	[
		ficha: load preFicha
		do carregarRegistro
	]
	[
		navegar 4
		exit
	]	
]


gravar:
[
	if nome/text = "" 
	[
		view/flags 
		[
			size 500x75
			title "Contato sem nome!"
			text "Informe o nome do contato para poder gravar."
			return
			at 200x45				
			button "Entendido" 100x25  bold  font-color 0.128.0
			[				
				unview
				exit
			] 		
		] [modal no-buttons]
	]

	if nome/text = "" [exit]	
	
	nomeArquivo: rejoin ["./reg/"nome/text".ficha"]

	xsexo:   case
			[
				masculino/data = true "M"
				feminino/data  = true "F"
			]

    if diaNasc/text = " " [diaNasc/text: none]
    if mesNasc/text = " " [mesNasc/text: none]
    if anoNasc/text = " " [anoNasc/text: none]

	xdiaNasc:       either diaNasc/text         = none              ["0"]                 [diaNasc/text]
	xmesNasc:       either mesNasc/text         = none              ["0"]                 [mesNasc/text]
	xanoNasc:       either anoNasc/text         = none              ["0"]                 [anoNasc/text]
	xapelido:       either apelido/text         = none              [to-string #"^(00)"]  [apelido/text]
	xnaturalidade:  either naturalidade/text    = none              [to-string #"^(00)"]  [naturalidade/text]
	xufn:           either ufn/text             = none              [to-string #"^(00)"]  [ufn/text]
	xddd:           either ddd/text             = none              [to-string #"^(00)"]  [ddd/text]
	xtelefone1:     either telefone1/text       = none              [to-string #"^(00)"]  [telefone1/text]
	xtelefone2:     either telefone2/text       = none              [to-string #"^(00)"]  [telefone2/text]
	xemail:         either email/text           = none              [to-string #"^(00)"]  [email/text]
	xtipo:          either tipo/text            = none              [to-string #"^(00)"]  [tipo/text]
	xrua:           either rua/text             = none              [to-string #"^(00)"]  [rua/text]
	xnumero:        either numero/text          = none              [to-string #"^(00)"]  [numero/text]
    xcomplemento:   either complemento/text     = none              [to-string #"^(00)"]  [complemento/text]
	xbairro:        either bairro/text          = none              [to-string #"^(00)"]  [bairro/text]
    xcidade:        either cidade/text          = none              [to-string #"^(00)"]  [cidade/text]
	xuf:            either uf/text              = none              [to-string #"^(00)"]  [uf/text]
	xcep1:          either cep1/text			= none              [to-string #"^(00)"]  [cep1/text]
	xcep2:			either cep2/text			= none              [to-string #"^(00)"]  [cep2/text]
	xobs1:			either obs1/text			= none              [to-string #"^(00)"]  [obs1/text]
	xobs2:			either obs2/text			= none              [to-string #"^(00)"]  [obs2/text]
	xobs3:			either obs3/text			= none              [to-string #"^(00)"]  [obs3/text]
	xobs4:			either obs4/text			= none              [to-string #"^(00)"]  [obs4/text]
	xobs5:			either obs5/text			= none              [to-string #"^(00)"]  [obs5/text]

	registro: reduce
		[
		  numRegistro/text
		  chavePrimaria/text
		  xapelido
		  nome/text
		  xsexo
		  xdiaNasc
		  xmesNasc
		  xanoNasc
		  xnaturalidade
		  xufn
		  xddd
		  xtelefone1
		  xtelefone2
		  xemail
		  xtipo
		  xrua
		  xnumero
		  xcomplemento
		  xbairro
		  xcidade
		  xuf
		  xcep1
		  xcep2
		  xobs1
		  xobs2
 		  xobs3
		  xobs4
		  xobs5
		]

	indice:
		rejoin
		[
			numRegistro/text "|" chavePrimaria/text "|" nome/text
		]

	save to-file nomeArquivo registro

	if	eNovo = true [save %./cfg/ordem.cfg reduce[numRegistro/text]]
	if	eNovo = true [write/append/lines %./cfg/indice.cfg indice]

	eNovo: false
	podeFoto: true
	show formulario
	do desabilitar
]

excluir:
[
	view/flags
	[
		title "Exclusão de Contato"
		size 450x75
		space 3x3
		across
		text "Confirma a exclusão do Contato?"
		return
		at 10x35
		button "SIM" 50x25  bold  font-color 255.0.0
			[
				arqOrigem:
				rejoin[
				"./reg/" nome/text ".ficha"
				] 
	
				arqDestino:
					rejoin[
					"./del/" nome/text ".ficha"
					]
					
				save to-file arqDestino load to-file arqOrigem
				
				delete to-file arqOrigem

				fotoOrigem:
					rejoin[
					"./fotos/" nome/text ".png"
					]

				if exists? to-file fotoOrigem
				[
					fotoGravar: make image! load to-file fotoOrigem

					fotoDestino:
						rejoin[
						"./del/" nome/text ".png"
						]

					save/as to-file fotoDestino fotoGravar 'png

					delete to-file fotoOrigem
				]

				do limpar
				do desabilitar
				do carregarFotoLixeira
				unview
			]
		at 390x35
		button "NÃO" 50x25 bold font-color 0.128.0
			[
				unview
			]
	 
	] [modal no-min]	
]

restaurar:
[

	preFichaRestaurar: request-file/title/file/filter "Escolha o contato" %"./del/" [ "Contatos" "*.ficha"]

	either not none? preFichaRestaurar
	[
		fichaRestaurar: load preFichaRestaurar

		arqOrigem:
		rejoin[
		"./del/" fichaRestaurar/4 ".ficha"
		]

		arqDestino:
			rejoin[
			"./reg/" fichaRestaurar/4 ".ficha"
			]

		save to-file arqDestino fichaRestaurar

		delete to-file arqOrigem

		fotoOrigem:
			rejoin[
			"./del/" fichaRestaurar/4 ".png"
			]

		if exists? to-file fotoOrigem
		[
		fotoGravar: make image! load to-file fotoOrigem

		fotoDestino:
			rejoin[
			"./fotos/" fichaRestaurar/4 ".png"
			]

		save/as to-file fotoDestino fotoGravar 'png

		delete to-file fotoOrigem
		]
		
		do carregarFotoLixeira
	]
	
	[exit]
]
	
esvaziar:
[ 
	view/flags
	[
		title "Esvaziamento da Lixeira"
		size 450x75
		space 3x3
		across
		text "Confirma o esvaziamento da Lixeira? Esta ação é absolutamente irreversível!"
		return
		at 10x35
		button "SIM" 50x25  bold  font-color 255.0.0
			[
				call %esvaziar.bat				
				lixeira/image: make image! load %./lixeira_vazia.png
				unview
			]
		at 390x35
		button "NÃO" 50x25 bold font-color 0.128.0
			[
				unview
			]
	 
	] [modal no-min]

]

editar:
[
	eNovo: false
	do habilitar
]	

limpar:
[
   clear numRegistro/text
   clear chavePrimaria/text
   clear apelido/text
   clear nome/text
   masculino/data: false
   feminino/data: false
   clear diaNasc/text
   clear mesNasc/text
   clear anoNasc/text
   clear naturalidade/text
   clear ufn/text
   clear ddd/text
   clear telefone1/text
   clear telefone2/text
   clear email/text
   clear tipo/text
   clear rua/text
   clear numero/text
   clear complemento/text
   clear bairro/text
   clear cidade/text
   clear uf/text
   clear cep1/text
   clear cep2/text
   clear obs1/text
   clear obs2/text
   clear obs3/text
   clear obs4/text
   clear obs5/text

   anos/text: ""
   idade/text: ""
   foto/image: load %./fotos/semfoto.png
]

habilitar:
[ 	 		   
	apelido/enabled?: true	
	masculino/enabled?: true
	feminino/enabled?: true
	diaNasc/enabled?: true
	mesNasc/enabled?: true
	anoNasc/enabled?: true
	naturalidade/enabled?: true
	ufn/enabled?: true
	ddd/enabled?: true
	telefone1/enabled?: true
	telefone2/enabled?: true
	email/enabled?: true
	tipo/enabled?: true
	rua/enabled?: true
	numero/enabled?: true
	complemento/enabled?: true
	bairro/enabled?: true
	cidade/enabled?: true
	uf/enabled?: true
	cep1/enabled?: true
	cep2/enabled?: true
	obs1/enabled?: true
	obs2/enabled?: true
	obs3/enabled?: true
	obs4/enabled?: true
	obs5/enabled?: true
]

desabilitar:
[
	apelido/enabled?: false
	nome/enabled?: false 
	masculino/enabled?: false
	feminino/enabled?: false
	diaNasc/enabled?: false
	mesNasc/enabled?: false
	anoNasc/enabled?: false
	naturalidade/enabled?: false
	ufn/enabled?: false
	ddd/enabled?: false
	telefone1/enabled?: false
	telefone2/enabled?: false
	email/enabled?: false
	tipo/enabled?: false
	rua/enabled?: false
	numero/enabled?: false
	complemento/enabled?: false
	bairro/enabled?: false
	cidade/enabled?: false
	uf/enabled?: false
	cep1/enabled?: false
	cep2/enabled?: false
	obs1/enabled?: false
	obs2/enabled?: false
	obs3/enabled?: false
	obs4/enabled?: false
	obs5/enabled?: false
]

fotografar:	
[
	if podeFoto = false 
	[
		view/flags 	
		[
			size 500x75
			title "Contato não gravado!"
			text "Grave o contato para inserir a foto."
			return
			at 200x45	
			button "Entendido" 100x25  bold  font-color 0.128.0
			[				
				unview
				exit
			] 		
		] [modal no-buttons]
	]	
	
	if podeFoto = false [exit]

   fotoOriginal: load request-file/title/filter
    "Escolha a foto"
    ["JPG JPEG PNG GIF BMP JFIF" "*.jpg; *.jpeg; *.png; *.gif; *.bmp; *.jfif"]

	fotoGravar: make image! fotoOriginal

    preExtensao: split to-string fotoOriginal "."
    extensao: preExtensao/2

    fotoDestino: rejoin ["./fotos/" nome/text ".png"]

    save/as to-file fotoDestino fotoGravar 'png

    foto/image: fotoGravar
   
    show formulario
]


carregarRegistro:
[
	case
	[
		ficha/5 = "M" masculino/data: true
		ficha/5 = "F" feminino/data:  true
	]

	numRegistro/text: ficha/1
	chavePrimaria/text: ficha/2
	apelido/text: ficha/3
	nome/text: ficha/4
	diaNasc/text: ficha/6
	mesNasc/text: ficha/7
	anoNasc/text: ficha/8
	naturalidade/text: ficha/9
	ufn/text: ficha/10
	ddd/text: ficha/11
	telefone1/text: ficha/12
	telefone2/text: ficha/13
	email/text: ficha/14
	tipo/text: ficha/15
	rua/text: ficha/16
	numero/text: ficha/17
	complemento/text: ficha/18
	bairro/text: ficha/19
	cidade/text: ficha/20
	uf/text: ficha/21
	cep1/text: ficha/22
	cep2/text: ficha/23
	obs1/text: ficha/24
	obs2/text: ficha/25
	obs3/text: ficha/26
	obs4/text: ficha/27
	obs5/text: ficha/28
	do etarizar
	do carregarFoto
]

carregarFoto:
[
    nomeFoto: rejoin ["./fotos/" ficha/4 ".png"]

    either exists? to-file nomeFoto
    [fotoCarregar: make image! load to-file nomeFoto]
    [fotoCarregar: make image! load %./fotos/semfoto.png]

    foto/image: fotoCarregar
]

carregarUltimo:
[
	aux1: load %cfg\ordem.cfg
	aux2: to-integer aux1
	ultimo: aux2 + 1
	if ultimo > 1 [navegar 4]
]

carregarFotoLixeira:
[
	temRegistrosApagados: length? read %./del/
    either temRegistrosApagados > 0
    [
		lixeira/image: make image! load %./lixeira_cheia.png
    ]
    [
		lixeira/image: make image! load %./lixeira_vazia.png
    ]

]

navegar: func [x]
[
nRegistros: read/lines %./cfg/indice.cfg

switch x
[
	1
		[			
			nCampos: split first nRegistros "|"
			ficha: load to-file rejoin["./reg/" nCampos/3 ".ficha"]
			ponteiro: to-integer nCampos/1
			do carregarRegistro
		]
	2
		[
			nCampos: split pick nRegistros (ponteiro - 1) "|"
			arquivoFicha: rejoin["./reg/" nCampos/3 ".ficha"]
			either exists? to-file arquivoFicha
			[ficha: load to-file arquivoFicha]
			[
				ponteiro: ponteiro -1
				do limpar				
				alert ["Excluido, clique novamente!"]
			]
			ponteiro: to-integer nCampos/1
			do carregarRegistro
		]
	3
		[
			nCampos: split pick nRegistros (ponteiro + 1) "|"
			arquivoFicha: rejoin["./reg/" nCampos/3 ".ficha"]
			either exists? to-file arquivoFicha
			[ficha: load to-file arquivoFicha]
			[
				ponteiro: ponteiro + 1
				do limpar				
				alert ["Excluido, clique novamente!"]
			]
			ponteiro: to-integer nCampos/1
			do carregarRegistro
		]
	4
		[
			nCampos: split last nRegistros "|"
			ponteiro: to-integer nCampos/1
			arquivoFicha: rejoin["./reg/" nCampos/3 ".ficha"]
			either exists? to-file arquivoFicha
			[ficha: load to-file arquivoFicha]
			[
				ponteiro: ponteiro - 1
				do limpar				
				alert ["Registro apagado, clique em ant"]
			]		
			do carregarRegistro
		]
]
do desabilitar
]

imprimir:
[

	xsexo:   case
			[
				masculino/data = true "M"
				feminino/data  = true "F"
			]
	xidade: do etarizar

	write %./temp/relatorio.txt ""
	write/append/lines  %./temp/relatorio.txt "Dados do Contato"
	write/append/lines  %./temp/relatorio.txt "^/"
	write/append/lines  %./temp/relatorio.txt rejoin ["Apelido: "  apelido/text]
	write/append/lines  %./temp/relatorio.txt rejoin ["Nome: "  nome/text " Sexo: " xsexo]
	write/append/lines 	%./temp/relatorio.txt rejoin ["Data Nascimento: " diaNasc/text "/" mesNasc/text "/" anoNasc/text " " idade/text " " anos/text ]
	write/append/lines 	%./temp/relatorio.txt rejoin ["Naturalidade: " naturalidade/text "/" ufn/text]
	write/append/lines 	%./temp/relatorio.txt rejoin ["Telefone: " "(" ddd/text ")" " " telefone1/text "-" telefone2/text]
	write/append/lines  %./temp/relatorio.txt rejoin ["Email: "  email/text]
	write/append/lines  %./temp/relatorio.txt rejoin ["Endereço: "  tipo/text " " rua/text " " numero/text]
	write/append/lines  %./temp/relatorio.txt rejoin ["Complemento: "  complemento/text " " "Bairro: " bairro/text]
	write/append/lines  %./temp/relatorio.txt rejoin ["Cidade: " cidade/text "/" uf/text " " "CEP: " cep1/text "-" cep2/text]
	write/append/lines  %./temp/relatorio.txt rejoin ["Obsevações:"]
	write/append/lines  %./temp/relatorio.txt rejoin [obs1/text]
	write/append/lines  %./temp/relatorio.txt rejoin [obs2/text]
	write/append/lines  %./temp/relatorio.txt rejoin [obs3/text]
	write/append/lines  %./temp/relatorio.txt rejoin [obs4/text]
	write/append/lines  %./temp/relatorio.txt rejoin [obs5/text]
	write/append/lines  %./temp/relatorio.txt "^/"
	write/append/lines  %./temp/relatorio.txt "^/"
	write/append/lines  %./temp/relatorio.txt "Desenvolvido por ALEXANDRE BARBOSA +55 31 9.8792-4184 alexandre.barbosa@acbdev.dev.br www.acbde.dev.br"


	call "notepad.exe /p .\temp\relatorio.txt"
]

does validarData:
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

validarMes:
[
	mesInvalido: false

	if (mesNasc/data < 0) or (mesNasc/data > 12) [mesInvalido: true]

	if  mesInvalido = true
	[
		view/flags
			[
				title "Mês inválido."
				size 500x60
				text "Mês preenchido incorretamente. Gentileza verificar."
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
