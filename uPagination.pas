unit uPagination;

interface

uses
  System.SysUtils, Vcl.ExtCtrls, System.Math;

type
/// <summary>
///   Ctor 1 receives quantity max of pagination and returns back CurrentPage and TotalPage;
///   Ctor 2 receives Max, TPanel and caption Panel and returns back CurrentPage,TotalPage, and Caption panel;
/// </summary>
  TPagination = class
  private
    procedure SetVisible();
    procedure SetCaption();
  public
    MaxRows: Integer;
    TotalRecords: Integer;
    TotalPages: Integer;
    CurrentPage: Integer;
    Offset: Integer;

    PanelCaption: string;
    PanelVisible: Boolean;
    Panel: TPanel;

  function SetPagination(AInitialPage: Integer = 1): Integer;
  function Rewind(): Integer;
  function Skip(): Integer;

  constructor Create(AMaxRows: Integer);

  constructor Create(AMaxRows: Integer;
    var APanel: TPanel; ACaptionPanel: string =  '');
  end;

const
  PANEL_CAPTION_DEFAULT = 'Page %s from %s';

implementation

{ TPagination }

constructor TPagination.Create(AMaxRows: Integer);
begin
  Self.MaxRows := AMaxRows;
  Self.PanelVisible := False;
end;

constructor TPagination.Create(AMaxRows: Integer;
  var APanel: TPanel; ACaptionPanel: string =  '');
begin
  Self.MaxRows := AMaxRows;

  if (ACaptionPanel.Trim = '') then
    Self.PanelCaption := PANEL_CAPTION_DEFAULT
  else
    Self.PanelCaption := ACaptionPanel;

  Self.PanelVisible := True;

  if not(Self.PanelVisible) then
    raise EArgumentNilException.Create('Ooops... TPanel must be passed!');

  Self.Panel := APanel;
end;

function TPagination.SetPagination(AInitialPage: Integer = 1): Integer;
begin
  Result := 0;

  Self.TotalPages := Ceil(Self.TotalRecords / Self.MaxRows);

  if (AInitialPage > 0) and (AInitialPage <= Self.TotalPages) then
  begin
    Self.CurrentPage := AInitialPage;
    Self.Offset := Self.CurrentPage * Self.MaxRows;

    if (Self.PanelVisible) then
    begin
      Self.SetVisible();
      Self.SetCaption();
    end;

    Result := (Self.CurrentPage - 1) * Self.MaxRows + 1;
  end;
end;

procedure TPagination.SetVisible();
begin
  if Self.Panel is TPanel then
    TPanel(Self.Panel).Visible := (Self.TotalRecords > Self.MaxRows)
      and (Self.CurrentPage <= Self.TotalPages);
end;

procedure TPagination.SetCaption();
begin
  Self.Panel.Caption := Format(Self.PanelCaption,
    [Self.CurrentPage.ToString(),
    Self.TotalPages.ToString()]);
end;

function TPagination.Rewind(): Integer;
begin
  Result := Self.SetPagination(Self.CurrentPage - 1);
end;

function TPagination.Skip(): Integer;
begin
  Result := Self.SetPagination(Self.CurrentPage + 1);
end;

end.
