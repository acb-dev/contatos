Red []

numerar: [
	aux1: load %cfg\ordem.cfg
	aux2: to-integer aux1
	ordem: aux2 + 1
]

chavear: [
    chave: to-string now/precise
    replace/all chave "-" ""
    replace/all chave "/" ""
    replace/all chave ":" ""
    replace/all chave "." ""
    replace chave "Jan" "01"
    replace chave "Feb" "02"
    replace chave "Mar" "03"
    replace chave "Apr" "04"
    replace chave "May" "05"
    replace chave "Jun" "06"
    replace chave "Jul" "07"
    replace chave "Aug" "08"
    replace chave "Sep" "09"
    replace chave "Oct" "10"
    replace chave "Nov" "11"
    replace chave "Dec" "12"
	take/part chave 19
]

etarizar:
[

dd:   diaNasc/text
mm:   mesNasc/text
aaaa: anoNasc/text



either any [dd = "" dd = "0" mm = "" mm = "0" aaaa = "" aaaa = "0"]

[
    idade/text: ""
]

[
dd:   to-integer diaNasc/text
mm:   to-integer mesNasc/text
aaaa: to-integer anoNasc/text

diaAtual: now/day
mesAtual: now/month
anoAtual: now/year

anosDeVida: anoAtual - aaaa

either mesAtual < mm
[anosDeVida: anosDeVida - 1]
[either mesAtual = mm
    [if diaAtual < dd [anosDeVida: anosDeVida - 1]]
    [anosDeVida: anosDeVida]
]

idade/text: to-string anosDeVida
anos/text: "anos"
]
]

validarMes:
[
    xMesNasc: to-integer mesNasc/text

    if any
       [
            xMesNasc < 0
            xMesNasc > 12
       ]
    [
        view/flags
        [
            title "Mês Inválido"
            size 300x60
            text "O mês deve ser um número entre 0 e 12"
            return
            at 100x30
            button "Entendido" 100x25  bold  font-color 0.128.0
			[
				unview
			]
        ] [no-buttons]
    ]
]


validarDia:
[
    xDiaNasc: to-integer diaNasc/text

    if any
       [
            xDiaNasc < 0
            xDiaNasc > 31
       ]
    [
        view/flags
        [
            title "Dia Inválido"
            size 300x60
            text "O dia deve ser um número entre 0 e 31"
            return
            at 100x30
            button "Entendido" 100x25  bold  font-color 0.128.0
			[
				unview
			]
        ] [no-buttons]
    ]
]



