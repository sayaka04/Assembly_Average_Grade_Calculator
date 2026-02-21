include "emu8086.inc"
.model tiny  
    
    
    
.data       

    msg     DB 10,13,10,13," TOTAL AVERAGE GRADE CALCULATOR $"

    border1 DB 10,13,"################################$"
    border2 DB 10,13,"--------------------------------$" 
    
    msg1    DB 10,13,10,13,"         Enter grade1: $"
    msg2    DB 10,13,"         Enter grade2: $"
    msg3    DB 10,13,"         Enter grade3: $"
    msg4    DB 10,13,"         Enter grade4: $" 
    AVERAGE DB 10,13,10,13,"TOTAL AVERAGE: $"

    continue DB 10,13,10,13,"continue? Yes = 1, No = 2: $" 
    ExitApp DB 10,13,10,13,10,13,"               ***THANK YOU***$"
        
        
        
.code      
        
        
        
    Start:
        
        ;Clear Terminal Screen
            mov AX, 3
            int 10h     
   
        ;Border 1
            lea DX,border1
            mov AH,09
            int 21h
            
        ;Header
            lea DX,msg
            mov AH,09
            Int 21h 

        ;Border 2
            lea DX,border2
            mov AH,09
            int 21h  
  
            
            
    First:

        ;PRINT Message 1
            lea DX,msg1
            Mov AH,09
            Int 21h   
        
        ;Clear Register Values   
            mov AX,0
            mov BX,0
            mov CX,0
            mov DX,0
            
        ;Take Input 1 FOR 10s value
            mov AH,1
            Int 21h  
            
        ;Subtract 48 inside AL (EXACT VALUE AS INPUTTED)
            sub AL,48       
            
        ;Transfer value inside AL to DL to (SECURE IT)
        ;Then RESET AX value back to 0
            mov DL,AL
            mov AX,0     
            
        ;Transfer value inside DL to AL, to MULTIPLY IT BY 10
            mov AH,DL
            mov BX,10
            mul BX     
            
        ;Transfer value inside AH to DL to (SECURE IT)
            mov DL,AH
              
        ;Clear Register Values   
            mov AX,0
            mov BX,0
            mov CX,0
    
        ;Take Input 2 FOR 1s value
            mov AH,1
            Int 21h  
            
        ;Subtract 48 inside AL (EXACT VALUE AS INPUTTED)
            sub AL,48                                                 
            add DL,AL   
                  
        ;MOVE / TRANSFER value from DX to SI
            mov SI,DX  
            
 
 
    Second:          
 
        ;PRINT Message 2
            lea DX,msg2
            Mov AH,09
            Int 21h   
        
        ;Clear Register Values   
            mov AX,0
            mov BX,0
            mov CX,0
            mov DX,0
            
        ;Take Input 1 FOR 10s value
            mov AH,1
            Int 21h  
            
        ;Subtract 48 inside AL (EXACT VALUE AS INPUTTED)
            sub AL,48       
            
        ;Transfer value inside AL to DL to (SECURE IT)
        ;Then RESET AX value back to 0
            mov DL,AL
            mov AX,0  
        
        ;Transfer value inside DL to AL, to MULTIPLY IT BY 10
            mov AH,DL
            mov BX,10
            mul BX
            
        ;Transfer value inside AH to DL to (SECURE IT)
            mov DL,AH
              
        ;Clear Register Values   
            mov AX,0
            mov BX,0
            mov CX,0
    
        ;Take Input 2 FOR 1s value
            mov AH,1
            Int 21h  
            
        ;Subtract 48 inside AL (EXACT VALUE AS INPUTTED)
            sub AL,48                                                 
            add DL,AL   
        
        ;THIS TIME       
        ;ADD value from DX to SI
        ;Previous input + Current input
            add SI,DX
                             
                             
 
    Third:          
 
        ;PRINT Message 3
            lea DX,msg3
            Mov AH,09
            Int 21h   
        
        ;Clear Register Values   
            mov AX,0
            mov BX,0
            mov CX,0
            mov DX,0
            
        ;INPUT 3
        ;Take Input FOR 10s value
            mov AH,1
            Int 21h  
            
        ;Subtract 48 inside AL (EXACT VALUE AS INPUTTED)
            sub AL,48       
            
        ;Transfer value inside AL to DL to (SECURE IT)
        ;Then RESET AX value back to 0
            mov DL,AL
            mov AX,0  
        
        ;Transfer value inside DL to AL, to MULTIPLY IT BY 10
            mov AH,DL
            mov BX,10
            mul BX
            
        ;Transfer value inside AH to DL to (SECURE IT)
            mov DL,AH
              
        ;Clear Register Values   
            mov AX,0
            mov BX,0
            mov CX,0
    
        ;Take Input FOR 1s value
            mov AH,1
            Int 21h  
            
        ;Subtract 48 inside AL (EXACT VALUE AS INPUTTED)
            sub AL,48                                                 
            add DL,AL   
            
        ;ADD value from DX to SI
        ;SI + Current input
            add SI,DX
      
      
      
    Fourth:          
 
        ;PRINT Message 4
            lea DX,msg4
            Mov AH,09
            Int 21h   
        
        ;Clear Register Values   
            mov AX,0
            mov BX,0
            mov CX,0
            mov DX,0
        
        ;INPUT 4
        ;Take Input FOR 10s value
            mov AH,1
            Int 21h  
            
        ;Subtract 48 inside AL (EXACT VALUE AS INPUTTED)
            sub AL,48       
            
        ;Transfer value inside AL to DL to (SECURE IT)
        ;Then RESET AX value back to 0
            mov DL,AL
            mov AX,0  
        
        ;Transfer value inside DL to AL, to MULTIPLY IT BY 10
            mov AH,DL
            mov BX,10
            mul BX
            
        ;Transfer value inside AH to DL to (SECURE IT)
            mov DL,AH
              
        ;Clear Register Values   
            mov AX,0
            mov BX,0
            mov CX,0
    
        ;Take Input FOR 1s value
            mov AH,1
            Int 21h  
            
        ;Subtract 48 inside AL (EXACT VALUE AS INPUTTED)
            sub AL,48                                                 
            add DL,AL   
               
        ;ADD value from DX to SI
        ;SI + Current input
            add SI,DX     
            
            
            
    GetAverage:

	    ;Border 2
            lea DX,border2
            mov AH,09
            int 21h 
	
        ;Clear Register Values   
            mov AX,0
            mov BX,0
            mov CX,0
            mov DX,0
    
        ;GET AVERAGE
        ;The Sum of INPUT 1,2,3, and 4 is inside SI
        ;(SUM/4) = (SI/4)
            mov AX,SI
            mov BX,4
            div BX 
    
        ;Transfer RESULT in DI
            mov DI,AX  
    
   
   
    GetASCII_valueOfNums:
    
        ;Clear Register Values   
            mov ax,0
            mov bx,0
            mov cx,0
            mov dx,0    
            
        ;The OUTPUT of (SUM/4) is inside DI
        ;It must be DIVIDEd by 10
        ;So that the 10s and 1s value can be separated
        ;And be PRINTED
        ;SEPARATELY
            mov AX,DI
            mov BX,10
            div BX   
        
        ;Clear Register Values in BP and SI
            mov BP,0
            mov SI,0
        
        ;Transfer 10s number from AX to BP
        ;Transfer 1s number from DX to SI
            mov BP,AX
            mov SI,DX
        
        ;ADD 48 to EACH register
        ;Values are printed using ASCII CODES
        ;THUS, separation of values is required     
            add BP,48
            add SI,48         
    
              
              
    PrintRESULT:
            mov AX,0
            mov DX,0  
        
        ;HEADER 2
            lea DX,AVERAGE
            mov AH,09
            int 21h
        
        
        ;Print 10s number
        ;First DIGIT
            mov AH, 2   ; Set AH to 2 (print character function)
            mov DX, BP  ; Load DL with the ASCII value stored in BP
            int 21h     ; Call the DOS interrupt 21h to print the character
            
            
        ;Print 1s number
        ;Second DIGIT        
            mov AH, 2   ; Set AH to 2 (print character function)
            mov DX, SI  ; Load DL with the ASCII value stored in SI
            int 21h     ; Call the DOS interrupt 21h to print the character
               
        ;Border 1
            lea DX,border1
            Mov AH,09
            Int 21h    
            
        
 
    REPEAT: 
        
        ;CONTINUE
            lea DX,continue
            mov AH,09
            int 21h
        
        ;INPUT  
            mov AH,1
            int 21H
            mov BH,AL
            sub BH,48
            
        ;IF 1 goto START:
            cmp BH,1
            je start
            
        ;IF 2 goto EXIT:
            cmp BH,2
            je exit   
            
        ;Default:
            jmp start
            
    EXIT: 
    
        ;Clear Terminal Screen
            mov ax, 3
            int 10h
        
        
        ;EXIT MESSAGE
            lea dx,ExitApp
            Mov ah,09
            Int 21h
