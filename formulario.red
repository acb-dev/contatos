Red [ ]

formulario: layout [
    title "Contatos"
    size 1000x510
    space 3x3
    below
    titulo: h5 middle 900 "Cadastro de Contatos."
    across
    button "Novo"        [do novo]
	button "Consultar"   [do consultar]
    button "Editar"      [do editar]
    button "Gravar"      [do gravar]
    button "<< Primeiro" [navegar 1]
    button "< Anterior"  [navegar 2]
    button "Próximo >"   [navegar 3]
    button "Último >>"   [navegar 4]
    button "Excluir"     [do excluir]
    button "Imprimir"    [do imprimir]
    button "Sair"        [quit]    
    return
    foto: image 100x100 %./fotos/semfoto.png
    at 30x200
    button "Foto" [do fotografar]
    origin 160x90
	text middle "Nº"
	numRegistro: text middle 40 ""
    text middle "Chave Primaria"
    chavePrimaria: text middle 185 ""    
    text middle 45 "Apelido"
    apelido: field 300 on-enter [set-focus nome]	
    return
    space 3X10
    text middle "Nome"
    nome: field 400  on-enter [set-focus diaNasc]
    text middle "Sexo"
    masculino: radio "Masculino"
    feminino:  radio "Feminino"
    return
    text middle "Nascimento(dd/mm/aaaa)"
    diaNasc: field 20 
        on-enter   [set-focus mesNasc]
    text middle 10 "/"
    mesNasc: field 20 
        on-enter   [set-focus anoNasc]
    text middle 10 "/"
    anoNasc: field 40
        on-enter [
            do etarizar
            set-focus naturalidade
        ]
    on-unfocus [do etarizar]
    text middle 30 "Idade"
    idade: text middle 18 ""
	anos: text middle 30 ""
	text middle "Naturalidade"
	naturalidade: field 200 on-enter [set-focus ufn]
    text middle 20 "UF"
    ufn: drop-down data[
        "Acre (AC)"
        "Alagoas (AL)"
        "Amapá (AP)"
        "Amazonas (AM)"
        "Bahia (BA)"
        "Ceará (CE)"
        "Distrito Federal (DF)"
        "Espírito Santo (ES)"
        "Goiás (GO)"
        "Maranhão (MA)"
        "Mato Grosso (MT)"
        "Mato Grosso do Sul (MS)"
        "Minas Gerais (MG)"
        "Pará (PA)"
        "Paraíba (PB)"
        "Paraná (PR)"
        "Pernambuco (PE)"
        "Piauí (PI)"
        "Rio de Janeiro (RJ)"
        "Rio Grande do Norte (RN)"
        "Rio Grande do Sul (RS)"
        "Rondônia (RO)"
        "Roraima (RR)"
        "Santa Catarina (SC)"
        "São Paulo (SP)"
        "Sergipe (SE)"
        "Tocantins (TO)"
    ]
    on-enter [set-focus ddd]
    return
    across
    text middle 25 "DDD"
    ddd: field 30 on-enter [set-focus telefone1]
    text middle 45 "Telefone"
    text middle 6 "9"
    telefone1: field 40 on-enter [set-focus telefone2]
    text middle 6 "-"
    telefone2: field 40 on-enter [set-focus email]
    text middle 30 "Email"
    email: field 400 on-enter [set-focus tipo]
    return
    text middle 24 "Tipo"
    tipo: drop-down 90 data[
            "Rua"
            "Avenida"
            "Praça"
            "Beco"
            "Alameda"
            "Rodovia"
            "Viela"
            "Viaduto"
            "Chácara"
            "Fazenda"
            "Estrada"
            "Sítio"
        ]
    on-enter [set-focus rua]
    text middle "Logradouro"
    rua: field 450 on-enter [set-focus numero]
    text middle 20 "n°"
    numero: field 60 on-enter [set-focus complemento]
    return
    text middle "Complemento"
    complemento: field 180 on-enter [set-focus bairro]
    text middle 35 "Bairro"
    bairro: field 200 on-enter [set-focus cidade]
    return
    text middle "Cidade"
    cidade: field 200 on-enter [set-focus uf]
    text middle 20 "UF"
    uf: drop-down data[
        "Acre (AC)"
        "Alagoas (AL)"
        "Amapá (AP)"
        "Amazonas (AM)"
        "Bahia (BA)"
        "Ceará (CE)"
        "Distrito Federal (DF)"
        "Espírito Santo (ES)"
        "Goiás (GO)"
        "Maranhão (MA)"
        "Mato Grosso (MT)"
        "Mato Grosso do Sul (MS)"
        "Minas Gerais (MG)"
        "Pará (PA)"
        "Paraíba (PB)"
        "Paraná (PR)"
        "Pernambuco (PE)"
        "Piauí (PI)"
        "Rio de Janeiro (RJ)"
        "Rio Grande do Norte (RN)"
        "Rio Grande do Sul (RS)"
        "Rondônia (RO)"
        "Roraima (RR)"
        "Santa Catarina (SC)"
        "São Paulo (SP)"
        "Sergipe (SE)"
        "Tocantins (TO)"
    ]
    on-enter [set-focus cep1]
    text middle 30 "CEP"
    cep1: field 42  on-enter [set-focus cep2]
    text middle 6 "-"
    cep2: field 30  on-enter [set-focus obs1]
    return
    text middle "Observação"
	space 0x0
	return
    obs1: field 650 no-border
		on-enter [set-focus obs2]
		on-key-down [if event/key = 'down [set-focus obs2]]
	return
	obs2: field 650 no-border
		on-enter [set-focus obs3]
		on-key-down [
			case [
				event/key = 'down [set-focus obs3]
				event/key = 'up   [set-focus obs1]
			]
		]	
	return
	obs3: field 650 no-border
		on-enter [set-focus obs4]
		on-key-down [
			case [
				event/key = 'down [set-focus obs4]
				event/key = 'up   [set-focus obs2]
			]
		]		
	return
	obs4: field 650 no-border
		on-enter [set-focus obs5]
		on-key-down [
			case [
				event/key = 'down [set-focus obs5]
				event/key = 'up   [set-focus obs3]
			]
		]			
	return
	obs5: field 650 no-border
		on-key-down [if event/key = 'up [set-focus obs4]]
    space 5x5
    text ""
    return
    rich-text middle 500x20 "Desenvolvido por Alexandre Barbosa +55 31 9.8792-4184" with [
    data: [17x18 bold 255.0.0]
    ]
    return
    text "alexandre.barbosa@acbdev.dev.br"
     button
        underline
        font [color: blue]
        "www.acbdev.dev.br"
        [browse https://www.acbdev.dev.br]	

    do carregarUltimo
	do desabilitar
	at 10x350
	lixeira: image 100x100
    do carregarFotoLixeira
	at 41x455
	button "Excluir"   40x14 font-color 255.0.0 [do excluir]
	at 34x473
	button "Restaurar" 53x14 font-color 0.128.0 [do restaurar]
	at 35x491
	button "Esvaziar" 53x14 bold font-color 255.0.0 [do esvaziar]
]
	
    formulario/menu: [
        "Gerenciar" [
            "Novo"             novo
			"Consultar"        consultar
            "Editar"           editar
			"Gravar"           gravar
        ]
		"Navegar" [
			"<< Primeiro"      navegar1
			"<  Anterior"      navegar2
			"Proximo   >"      navegar3
			"Último   >>"      navegar4
			"Procurar"         procurar
		]
		"Lixeira" [
            "Excluir"          excluir
            "Restaurar"        restaurar
            "Esvaziar Lixeira" esvaziar
		]
		"Relatórios" [
			"Imprimir"         imprimir
			"Listar"           listar
		]
		"Sair" sair
    ]
	
    formulario/actors: make object! 
    [
		on-menu: func [face [object!] event [event!]]
        [
			if event/picked = 'novo       [do novo]
			if event/picked = 'consultar  [do consultar]
			if event/picked = 'editar     [do editar]
			if event/picked = 'gravar     [do gravar]
			if event/picked = 'navegar1   [navegar 1]
			if event/picked = 'navegar2   [navegar 2]
			if event/picked = 'navegar3   [navegar 3]
			if event/picked = 'navegar4   [navegar 4]
			if event/picked = 'procurar   [quit]
			if event/picked = 'excluir    [do excluir]
			if event/picked = 'restaurar  [do restaurar]
			if event/picked = 'esvaziar   [do esvaziar]
			if event/picked = 'imprimir   [do imprimir]			
        ]
			
		on-down: func [face [object!] event [event!]] [
			editar]
		
		on-key-down: func [face [object!] event [event!]]
        [			
		if	event/key = 'F1         [browse %ajuda.html]
        if	event/key = 'F2         [browse https://www.acbdev.dev.br]
        if	event/key = 'F3         [do novo]
        if	event/key = 'F4         [do editar]
        if	event/key = 'F5         [do gravar]
        if	event/key = 'F6         [do imprimir]
        if	event/key = 'F7         [do validarData]
        if  event/key = 'F8         [do validarCEP]
        if  event/key = 'F10		[do esvaziar]
        if  event/key = 'F11        [do restaurar]
        if  event/key = 'F12        [do excluir]
	    ]
    ]	

view/flags formulario [resize]
