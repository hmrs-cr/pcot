(*
 *   HM PCOT - Administrador de Cyber cafes, Internet cafes y similares.
 *   Copyright (c) 2004-2005  Hector Mauricio Rodríguez Segura
 *   ranametal at users dot sourceforge dot net
 *
 *   [LICENSE HERE]
 *
 *   Configuración para el compilador
 *
 *)

{ $Id: config.inc,v 1.5 2007/12/15 16:45:47 ranametal Exp $ }


// Compila usando CLX en lugar de VCL
// NOTA: En Windows no se garantiza que el programa compilará correctamente
// si se define este símbolo.
{.$DEFINE PCOT_USE_CLX}

// En Linux no existe la VCL por lo que nos aseguramos que siempre compilemos
// usando la CLX
{$IFDEF LINUX}
  {$IFNDEF PCOT_USE_CLX}
    {$DEFINE PCOT_USE_CLX}
  {$ENDIF}
{$ENDIF}

// Indica que se puede usar una clave maestra en todos los dialogos que soliciten
// clave. La suma md5 de la clave maestra debe estar definido como una constante
// string en el archivo DeclareMD5MasterKey.inc
// Ej.:
//const
//  MD5MasterKey: string = '3dda04a21da94cea054527dce6adfb72';

{$DEFINE PCOT_USE_MASTERKEY}

{.$DEFINE USE_CAJA}
{.$DEFINE USE_INV}

{$DEFINE PCOT_LIMITED}

// Favor eliminar esto para poder compilar correctamente
// Se usa solo para depuración
{$IFNDEF PCOT_USE_CLX}
  {.$DEFINE PCOT_USE_KASSANDRA}
{$ENDIF}

