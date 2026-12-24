			jQuery(document).ready(function() {
				jQuery('area[rel=tooltip]').mouseover(function(e) {
					var idProvincia = jQuery(this).attr('id');
					var nombreProvincia = jQuery(this).attr('name');
					jQuery(this).attr('title','');
					jQuery("#imgMapa").append('<div id="tooltipMapa"><div class="tipHeader"></div><div class="tipBody">' + nombreProvincia+ '</div><div class="tipBottom"></div></div>');
					jQuery('#tooltipMapa').css('top', e.pageY + 10 );  
					jQuery('#tooltipMapa').css('left', e.pageX + 20 );
					jQuery('#tooltipMapa').show();
					jQuery('#imgMapa').removeClass('ecuador');
					jQuery('#imgMapa').addClass(idProvincia);
				}).mousemove(function(e) {
					jQuery('#tooltipMapa').css('top', e.pageY + 10 );
					jQuery('#tooltipMapa').css('left', e.pageX + 20 );
				}).mouseout(function() {
					var tip = jQuery(this).attr('id');		
					jQuery(this).attr('title',jQuery('.tipBody').html());
					jQuery("#imgMapa").children('div#tooltipMapa').remove();
					jQuery('#imgMapa').removeClass(tip);	
					jQuery('#imgMapa').addClass('ecuador');
				}).click(function() {
					var idProvincia = jQuery(this).attr('id');
					jQuery("#frmMapa\\:comboProvincia").val(idProvincia);
					jQuery('.prv').hide();					
					jQuery('#data_'+idProvincia).show("slow");
				});
				
			});	
			
			jQuery("#frmMapa\\:comboProvincia").change(function() {
				var idProvincia = jQuery(this).val();
				jQuery('.prv').hide();
				jQuery('#data_'+idProvincia).show("slow");				
			});
			