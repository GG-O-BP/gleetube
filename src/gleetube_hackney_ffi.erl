-module(gleetube_hackney_ffi).

-export([send/8]).

%% Send an HTTP request via hackney with proxy and timeout options.
%% Proxy, ProxyAuth, ConnectTimeout, RecvTimeout are Gleam Option types:
%%   {some, Value} or none
send(Method, Url, Headers, Body, Proxy, ProxyAuth, ConnectTimeout, RecvTimeout) ->
    BaseOpts = [{with_body, true}],
    Opts1 = add_proxy(BaseOpts, Proxy),
    Opts2 = add_proxy_auth(Opts1, ProxyAuth),
    Opts3 = add_timeout(Opts2, connect_timeout, ConnectTimeout),
    Opts4 = add_timeout(Opts3, recv_timeout, RecvTimeout),
    case hackney:request(Method, Url, Headers, Body, Opts4) of
        {ok, Status, ResponseHeaders, ResponseBody} ->
            {ok, {response, Status, ResponseHeaders, ResponseBody}};
        {ok, Status, ResponseHeaders} ->
            {ok, {response, Status, ResponseHeaders, <<>>}};
        {error, Error} ->
            {error, {other, Error}}
    end.

add_proxy(Opts, {some, Proxy}) when is_binary(Proxy) ->
    [{proxy, binary_to_list(Proxy)} | Opts];
add_proxy(Opts, _) ->
    Opts.

add_proxy_auth(Opts, {some, {User, Pass}}) ->
    [{proxy_auth, {binary_to_list(User), binary_to_list(Pass)}} | Opts];
add_proxy_auth(Opts, _) ->
    Opts.

add_timeout(Opts, Key, {some, Value}) when is_integer(Value) ->
    [{Key, Value} | Opts];
add_timeout(Opts, _Key, _) ->
    Opts.
