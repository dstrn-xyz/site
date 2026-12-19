@foreach(node of pageContents.tocs)
  <ul class="toc-list">
    <li>
      <a href="#{{ node.id }}" class="toc-link">{{ node.text }}</a>
      @if(node.children.length)
        <ul class="toc-sub">
          @foreach(child of node.children)
            <li><a href="#{{ child.id }}" class="toc-link toc-link--sub">{{ child.text }}</a></li>
          @endforeach
        </ul>
      @endif
    </li>
  </ul>
@endforeach
