use js;
sub rSynchSlides( $editor, $nodes ) is export {
	my $top = $editor.getFirstVisibleRow();
	my $last;
	for $nodes.list -> $elem {
		FIRST { $last = $elem }
		my $line = $elem<data-fileline>;
		last if $line.Int > $top;
		$last = $elem;
	}
	$last.scrollIntoView
}

