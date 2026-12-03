Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307986;
	b=wFLalOzoYEVdUdquUgC+j3AXywJP+bNOmYka3J9MQi69GXJpq3nON/zk72C4H1rQ36Eu
	 ZIHiMmz46X88mekSrUqSmSEX+dC9ULM4iJooIRngs60QWsY30ChvgHjCYV39qGl3CNqMJ
	 8jFe1ftPtP0D65MAMNdMZOz0GsGGxivtEcMk2y0wwoGnNty/+Eyrsk0dsolPbNNAsOmIn
	 MBFOL2bZb3iNMdrxgI3wpLVKRu+FRJ385W3mmC60ASOJAcuaklnMPSs2DYT9FKSM0RWye
	 l5oTsS1Mqt+jbsh49qeoZEBkhyObR4npYlh0XzDsjFNXCZVfiP+8q1HKAyxFVUO16kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307986;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=e32iS1DXnjAHs3HREt+LgOTPVEXxjbY47y1uXbEdfM8=;
	b=QaL4lAoaW97CtUmDXonsZU4UWCtbnz+jXODos+1Rd+Va+AljR8Z2G+s6u53Ig8bEn1Qb
	 rE2vzU98+z30u1Rf7CCeTezBNqU9/8spOKB4XAk/ZQwobBS+Jc8IlzAebofwrjuYqkvIe
	 AYsDyknJR0LI2WwcO9MKtgzAYg41ugC38Mxv52MQJykdTy+koEUZvyPt1xsXEoAfZjpGv
	 T1owUdXOo/nqynUxS75/OhKBqqBWcc44O8KtMWRB1KbKxHDF5LfN0nSgLInSEoZkAu1Lu
	 Qkq9Cu3GuqinPMhsXh4Ucl5zJU+kpWABkestSD+Iqtpz5B1d5WoJOtXEDMjo6+T3/4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X3MlFuKr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2C6E606A32C
	for <kvmarm@lists.linux.dev>; Thu,  3 Dec 2026 14:26:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X3MlFuKr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62F3A1F000C1;
	Thu,  3 Dec 2026 14:26:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796307985;
	bh=e32iS1DXnjAHs3HREt+LgOTPVEXxjbY47y1uXbEdfM8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X3MlFuKrpJCUiePogRcSQRFCPOnrfUuI9sp9HhGaD3RD9UEqCGm8ACswcPzd+VX1d
	 K2ZINqXKP8pHGf4WYXCTSiYEZIQf1h9c6Et2hs1HpidZaP3EIq7Yr+ZZ53AJAyjwdu
	 oHucmzNWLRoPHk8vc0a0JrPT/fbJuYVgdEMFWlWP4J+eOFrNUTrVJROBogoATEf9XH
	 gNia0qUywdrxT9Ndan7J/UYYc5TKmAywhkjqAN7pDQ+FGY63P/YkdJIuDwuEyVORsH
	 eTe+MlmxNqIb0CwCenyMh6zNCuX6q3rQ/AfHYuPJtW8kjbX1Mr6/Bdkhw3GqBSV0TT
	 7oUOwUQVSza0g==
Message-ID: <sashiko-outbox-247964@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 09/24] KVM: arm64: Add a range to hyp_poison_page()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vincent Donnefort" <vdonnefort@google.com>, kvmarm@lists.linux.dev
Cc: "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261203115209.1690207-10-vdonnefort@google.com>
References: <20261203115209.1690207-1-vdonnefort@google.com>
 <20261203115209.1690207-10-vdonnefort@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 14:26:25 +0000
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: arm64: changelog claims nr_pages instead of size in
  hyp_poison_range()
--

commit f7bbe383208e5b4482797114ee8c110e048b2ff9
Author: Vincent Donnefort <vdonnefort@google.com>

KVM: arm64: Add a range to hyp_poison_page()

This commit renames hyp_poison_page() to hyp_poison_range() and extends
it to take a size argument, using __apply_guest_page() so that PMD_SIZE
fixmaps can be used when possible.

> In preparation for supporting stage-2 huge mappings for protected VMs,
> add a nr_pages argument to the memory poisoning mechanism.

[Severity: Low]
Should this say a size argument rather than nr_pages?  hyp_poison_range()
takes a byte size (u64 size) and passes it directly to
__apply_guest_page(), and both callers pass PAGE_SIZE rather than a page
count.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203115209.1690=
207-1-vdonnefort@google.com?part=3D9
