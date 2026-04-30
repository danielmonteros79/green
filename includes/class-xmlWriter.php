<?php
// Simon Willison, 16th April 2003
// Based on Lars Marius Garshol's Python XMLWriter class
// See http://www.xml.com/pub/a/2003/04/09/py-xml.html

/*
		<zoo>
		$xml->push('zoo');
		
		<name>Kola</name>    
    $xml->element('name', $animal[2]);    

		<animal species="hamster">
    $xml->push('animal', array('species' => $animal[0]));
*/

class xmlWriter{
    var $xml;
    var $indent;
    var $stack = array();

    function xmlWriter($indent = '  ') 
    {
        $this->indent = $indent;
        /*
        $this->xml = '<?xml version="1.0" encoding="utf-8"?>'."\n";
        */
    }

    function _indent()
    {
        for ($i = 0, $j = count($this->stack); $i < $j; $i++) 
        {
            $this->xml .= $this->indent;
        }
    }

    function push($element, $attributes = array()) 
    {
        $this->_indent();
        $this->xml .= '<' . $element;
        foreach ($attributes as $key => $value) 
        {
           $this->xml .= ' '.$key.'="' . htmlentities($value) . '"';
        }
        $this->xml .= ">\n";
        $this->stack[] = $element;
    }

    function element($element, $content, $attributes = array()) 
    {
        $this->_indent();
        $this->xml .= '<'.$element;
        foreach($attributes as $key => $value)
        {
            $this->xml .= ' '.$key.'="'.htmlentities($value).'"';
        }
        $this->xml .= '>'.htmlentities($content).'</'.$element.'>'."\n";
    }
    
    function emptyelement($element, $attributes = array()) 
    {
        $this->_indent();
        $this->xml .= '<'.$element;
        foreach ($attributes as $key => $value) 
        {
            $this->xml .= ' '.$key.'="'.htmlentities($value).'"';
        }
        $this->xml .= " />\n";
    }
    
    function pop() 
    {
        $element = array_pop($this->stack);
        $this->_indent();
        $this->xml .= "</$element>\n";
    }
    
    function getXml() 
    {
        return $this->xml;
    }
}
?>  