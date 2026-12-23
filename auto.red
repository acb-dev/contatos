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

etarizar_bak2:
[

   if  not integer? any [anoNasc/data mesNasc/text diaNasc/data]
   [
      view/flags
        [
            title "Apenas números são permitidos nos campos numéricos"
            size 500x60
            text "Os campos de datas devem ser preenchidos apenas com números"
            return
            at 200x30
            button "Entendido" 100x25  bold  font-color 0.128.0
            [
                unview
                exit
            ]
        ] [no-buttons]
     ]

   either anoNasc/data = ""
   [
        aaaa: 0
   ]
   [
        aaaa: to-integer anoNasc/data
   ]

   either mesNasc/text = ""
   [
        mm: 0
   ]
   [
        mm: to-integer mesNasc/text
   ]

     either diaNasc/data = ""
   [
        dd: 0
   ]
   [
        dd: to-integer anoNasc/data
   ]

   anoAtual: now/year



    if any
    [
        aaaa < 0
        aaaa > anoAtual
    ]
    [
        view/flags
        [
            title "Ano Inválido"
            size 320x60
            text "Revise o ano, ele não pode ser negativo e nem no futuro"
            return
            at 110x30
            button "Entendido" 100x25  bold  font-color 0.128.0
            [
                unview
            ]
        ] [no-buttons]
    ]

    dd:   diaNasc/text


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

etarizar_bak:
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



