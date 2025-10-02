; Display time on screen   and call out with  CW tones each half hour.
; exit with q key
    
    .model tiny
    .code

    .startup            ; gives org 0100h for com program

    hrs     db      0   ; define varables
    thrs    db      0
    min     db      0
    tmin    db      0
    sec     db      0
    tsec    db      0
    dur     db	    0
    asc     db	    0

    ;~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
	    call   clear      ; clear screen sub


 start:	    jmp	  time	      ; jump to the start of program
 endall:    int    20h	     ; falls through and ends program

   ;-------------------------------------------------------------
 time:
	   mov    ah,02h    ; dos call to get time
	   int    1ah       ; in BCD format
	   mov	  sec,dh    ; copy seconds
	   mov    min,cl    ; copy minutes
	   mov    hrs,ch    ; copy hours
	   mov    tsec,dh   ; copy for 10s of seconds
	   mov    tmin,cl   ; copy for 10's of minuts
	   mov    thrs,ch   ; copy for 10's of hours
	   and	  tsec,0f0h    ; remove 10s of seconds from bite
	   mov    cl,4
	   shr    tsec,cl          ; move masked bits into place
	   and    sec,0fh     ; remove seconds form bite
	   and	  tmin,0f0h    ; remove 10s of minuts from bite
	   mov    cl,4
	   shr    tmin,cl
	   and    min,0fh     ; remove seconds form bite
	   and	  thrs,0f0h    ; remove 10s of hours form bite
	   mov    cl,4
	   shr    thrs,cl        ; move masked bits into place
	   and    hrs,0fh     ; remove hours from bite
	   mov	  ah,0fh      ; get active video page in reg bh, bios call
	   int    010h
	   mov	  ah,02h      ; set cursor with bios call
	   mov	  dh,05h      ; this th the y coordinate
	   mov    dl,05h      ; and this must be the x coordinate
	   int    010h
	   mov	  ah,0eh	    ; setup for dos call to print
	   add    thrs,030h   ;change to ASCII
	   mov    al,thrs ; load in 10s of hours
	   int	  010h	    ; bios call
	   mov	  ah,0eh
	   add    hrs,030h  ; change to ASCII
	   mov    al,hrs ; load in hours
	   int	  010h
	   mov	 ah,0eh
	   mov   al,3ah  ; display : to seperate time
	   int	 010h
	   mov	 ah,0eh
	   add   tmin,030h     ; change to ASCII
	   mov   al,tmin        ; load in 10s of minuts
	   int	 010h
	   mov	 ah,0eh
	   add   min,030h
	   mov   al,min      ; load in minuts
	   int	 010h
	   mov	 ah,0eh
	   mov   al,3ah
	   int   010h
	   mov	 ah,0eh
	   add   tsec,030h
	   mov   al,tsec         ; load in 10s of seconds
	   int	 010h
	   mov	 ah,0eh
	   add   sec,030h
	   mov   al,sec        ; load in seconds
	   int	 010h

	   mov	 ah,01h       ; setup to check for key press
	   int	 016h	      ; bios call
	   je	 fstchk

	   mov	 ah,00h       ; bios setup to read keyboard
	   int	 016h	      ; read keybord bios call
	   cmp	 al,020h      ; check for 20h (asc for space bar)
	   je	 callcw       ; if space bar is pressed  call out time
	   cmp	 al,071h	; check for 71h (asc q)
	   je	 endall       ; if q is pressed go to end program

 fstchk:   cmp	 tmin,033h	; check for half hour
	   je	 timchk       ; jump to timchk if equal
	   cmp	 tmin,030h	; check for on hour
	   jne	 start	      ; jump to display time if not equal to hour
 timchk:   cmp	 min,030h	; check for zero minutes
	   jne	 start	      ; jump to display time if not zero minuts

 callcw:   call dat	  ;t
	   call nspace
	   call dit	   ;h
	   call dit
	   call dit
	   call dit
	   call nspace
	   call dit	  ;e
	   call nspace
	   call nspace
	   call dat	  ;t
	   call nspace
	   call dit	  ;i
	   call dit
	   call nspace
	   call dat	  ;m
	   call dat
	   call nspace
	   call dit	 ;e
	   call nspace
	   call nspace
	   call dit	  ;i
	   call dit
	   call nspace
	   call dit	   ;s
	   call dit
	   call dit
	   call nspace
	   call nspace


	   mov	al,thrs
	   call zero
	   mov	al,hrs
	   call zero
	   mov	al,tmin
	   call zero
	   mov	al,min
	   call zero
	   call nspace
	   call nspace
	   call nspace
	   call nspace
	   call nspace

	   jmp start

	   ; ********** Start of CW jump table ***************

  zero:	   cmp	 al,030h
	   jne	 one
	   call  dat
	   call  dat
	   call  dat
	   call  dat
	   call  dat
	   call  nspace	  ; Pause between CW numbers
	   ret
 one:	   cmp	al,031h
	   jne two
	   call  dit
	   call  dat
	   call  dat
	   call  dat
	   call  dat
	   call  nspace
	   ret
 two:	   cmp	al,032h
	   jne	three
	   call  dit
	   call  dit
	   call  dat
	   call  dat
	   call  dat
	   call  nspace
	   ret
 three:    cmp al,033h
	   jne four
	   call  dit
	   call  dit
	   call  dit
	   call  dat
	   call  dat
	   call  nspace
	   ret
 four:	   cmp	 al,034h
	   jne	five
	   call  dit
	   call  dit
	   call  dit
	   call  dit
	   call  dat
	   call  nspace
	   ret
 five:	   cmp	al,035h
	   jne	six
	   call  dit
	   call  dit
	   call  dit
	   call  dit
	   call  dit
	   call  nspace
	   ret
  six:	   cmp	al,036h
	   jne	seven
	   call  dat
	   call  dit
	   call  dit
	   call  dit
	   call  dit
	   call  nspace
	   ret
  seven:   cmp	al,037h
	   jne	eight
	   call  dat
	   call  dat
	   call  dit
	   call  dit
	   call  dit
	   call  nspace
	   ret
  eight:   cmp	al,038h
	   jne	nine
	   call  dat
	   call  dat
	   call  dat
	   call  dit
	   call  dit
	   call  nspace
	   ret
 nine:	   cmp	al,039h
	   ; jne to what ever in the future
	   call  dat
	   call  dat
	   call  dat
	   call  dat
	   call  dit
	   call  nspace
	  ret

       ;********** Sub to clear screen ******************

clear:
	   mov   ah,02h   ; setup for bios  set cursor    
	   mov   dh,00h   ; set cursor y position
	   mov   dl,00h   ; set curson x position
	   int   010h     ; bios call
	   mov   cx,07d0h  ; load number of screen spaces  
clragn:    mov   ah,0eh    ; set up for bios teletype print           
	   mov	 al,020h   ; print a space to clear the screen
	   int   010h      ; bios teletype print call  
	   loop  clragn
	   ret



      ;*************************************************
	       
	   ; Sub to Make tones on the speaker
	   ; make a dash and a dit for code output
    





  dit:	    mov   dur,01h
	    jmp   begin
  dat:	    mov   dur,03h

  begin:    in	  al,061h   ; speaker and timmer
	    or	  al,03h    ; set bits 0 and 1
	    mov   bl,al     ; move value from port 61h for use latter
	    mov   dx,094ch  ; set freq for speaker   abt 500 Hz.
	    mov   al,0b6h   ; send b6h to port -
	    out   043h,al   ; - to port 43h to setup timmer

	    mov   al,dl     ; low bite of dx into al
	    out	  042h,al   ; set timmer freq. -1
	    mov   al,dh     ; high bite of dx into al
	    out	  042h,al   ; set timmer freq. -2
	    mov   al,bl     ;
	    out   061h,al   ; restore al
	   push   dx	    ; store dx for sound freq.
	   mov	  cx,00h    ; load 0 into tick counter
	   mov	  dx,00h    ; load 0 into 32 bit tick counter
	   mov	  ah,01h    ; setup for tick counter set
	   int	  01ah	    ; call tick counter set

 return:   mov	  ah,00h    ; setup for get tick counter at 18.2 ticks/sec.
	   int	  01ah	    ; call for tick count
	   cmp	  dl,dur    ; compare dl to 56 , abt 5 sec ?
	   jb	  return
	   pop	  dx	    ; return dx to sound freq. value

	   mov	  al,bl
	   and	  al,0fch
	   out	  061h,al


 space:	   mov	 cx,00h      ; start of space delay
	   mov	 dx,00h
	   mov	 ah,01h
	   int	 01ah	     ; call to set 16 bit tick counter with zero
 tick:	  mov	 ah,00h
	   int	 01ah	    ; get tick counter value in reg dl
	   cmp	 dl,2	    ; set legnth of delay
	   jb	 tick
	   ret		    ; end of space delay


 nspace:   mov	cx,00h	    ; start of nspace delay
	   mov	dx,00h
	   mov	ah,01h
	   int	01ah	    ; call to set 16 bit tick counter to zero
 ticker:   mov	 ah,00h
	   int	 01ah	    ; call to get tick counter value in reg dl
	   cmp	 dl,07h     ; set legnth of delay
	   jb	ticker
	   ret

	   end













	       
