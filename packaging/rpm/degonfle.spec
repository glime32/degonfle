Name:           degonfle
Version:        0.1.1
Release:        1%{?dist}
Summary:        A gzip compressor and decompressor written from scratch
License:        MIT
URL:            https://github.com/glime32/degonfle
Source0:        %{url}/archive/refs/tags/v%{version}.tar.gz#/%{name}-%{version}.tar.gz

BuildRequires:  cargo >= 1.88
BuildRequires:  rust >= 1.88
BuildRequires:  gcc

%global debug_package %{nil}

%description
Compresses and decompresses gzip files. Its files open with gzip, and the other way round.

%prep
%autosetup

%build
cargo build --release --offline --locked

%check
cargo test --release --offline --locked

%install
install -Dm755 target/release/%{name} %{buildroot}%{_bindir}/%{name}

%files
%license LICENSE
%doc README.md
%{_bindir}/%{name}

%changelog
* Sat Jan 02 2027 glime32 <205535516+glime32@users.noreply.github.com> - 0.1.1-1
- First package
