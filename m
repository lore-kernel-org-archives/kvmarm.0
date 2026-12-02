Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796178890;
	b=BJuj9jwHr2hgsfucAKFEolbY4p6qwBR5naHsuWkcyJAiIlRVswueiZgpXTBi23SXXlpR
	 k4GEUQ/AMN/XfiUQoJ+Sb5mL54iRzYRzzHhTrtEese6pGteeziNm5VSNpmbu1y209LcxG
	 hU4K35uI9QmrgP9vRirB/maTEQEa6/zD22yMNji6VojdVpDwl3wm9xZuZCQRBoK5NThy4
	 QRblkcnkJXQhHjvnEuHzxrVvV9fkyOA8uTqV0jmj1/ZjhPsA/m5w07vin1ILNI6YraBPo
	 yKjxanCBA5127BosLm3QyjF21wbtr9jPZ1YA2kyODdlxlhkhEIUzlQZ10u3qPXBSaTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796178890;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=npRTWmfBCIXy+0rfG3oj65mq3jtoiQV9xC0s0BswDTY=;
	b=cXbk30egFtEIWPw7mSgmgAqtaCiCHMgOE1ybFFM3woRqm7rxdsm6V7FYVjcq26iS5qgE
	 GPmyN1BYzexHIxHXP2ZT6Sos/4Gd7QyxPNdLCFtxkWUTfxXC6pyZfq9QLwvpTIWWAp/fx
	 t58Kfe87yKv8iyyEFi2XWKtFSPgZWcmk0BebZNOz4gVZLqsRAhI9rXtvno3zz2sbHZn8P
	 JaEx42ajAmuYf2K9R/OXPH8HZgxysg8BlJ5DxRetOY+WV2otmrZPT5LsETgqLNgC8IGHc
	 dlA45AEZmhG7atrlst4Q/umyMWn2Tj3xndA0uNEtanUTT9HK2hR1h3u+CwYqICcRsyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CNxZDAda;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7014E606A322
	for <kvmarm@lists.linux.dev>; Wed,  2 Dec 2026 02:34:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CNxZDAda
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47CE41F000C1;
	Wed,  2 Dec 2026 02:34:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796178889;
	bh=npRTWmfBCIXy+0rfG3oj65mq3jtoiQV9xC0s0BswDTY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CNxZDAdaMsA68/XTslz7K1ERKKKRgnCxYOIoF2JA9EjmDtYNvB9Nkrm/Y2Emj69L3
	 T+IfpvPpW7DAXOHnpOZPyLAFnTQyQxushy9fblLarAqKuOhX+nxTJOiVz7PSJ38BS2
	 wAiFM5J9fn0IzlZ7kxtkevaUNEzAz1hRW/dhB7wvxdRKa6LElQxvqKazuPY5I8gO/M
	 mgV3unsLD17Y6pR6xH6Jr7DLRfiP63iWIVwtjJVNoaEko0Vr32KfwJ+A8UdoKHPTJs
	 y3cuCEsdwH/wU9EGwaU2FUrI3XftJ6BZQzU/OnA+ulfHmFBQ/VAO9vzdGYtUvN+om8
	 V48hJLuiaPTDw==
Message-ID: <sashiko-outbox-244686@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 26/43] arm64: Convert KVM and hugetlb size
 switches to if/else
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Curtin" <ericcurtin17@gmail.com>
Cc: kvmarm@lists.linux.dev, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261201015240.1017259-27-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
 <20261201015240.1017259-27-ericcurtin17@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 02:34:48 +0000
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
- [High] KVM: arm64: unmatched opening brace in
  kvm_s2_resolve_vma_size() breaks build
--

commit 215afdb5781670e0c14178d1cd6ed919a9cc4e0c
Author: Ryan Roberts <ryan.roberts@arm.com>

arm64: Convert KVM and hugetlb size switches to if/else

This commit replaces switch statements on page shift and size macros in
arch/arm64/kvm/mmu.c and arch/arm64/mm/hugetlbpage.c with if/else chains
to prepare for non-constant boot-time page sizes.

> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index 86aa0b6fa8b57..c3a5ee486ae88 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c
> @@ -1929,29 +1929,24 @@ static short kvm_s2_resolve_vma_size(const struct=
 kvm_s2_fault_desc *s2fd,
>  		vma_shift =3D get_vma_page_shift(vma);
>  	}
> =20
> -	switch (vma_shift) {
>  #ifndef __PAGETABLE_PMD_FOLDED
> -	case PUD_SHIFT:
> -		if (fault_supports_stage2_huge_mapping(s2fd, PUD_SIZE))
> -			break;
> -		fallthrough;
> +	if (vma_shift =3D=3D PUD_SHIFT) {
> +		if (!fault_supports_stage2_huge_mapping(s2fd, PUD_SIZE))
> +			vma_shift =3D PMD_SHIFT;
> +	}
>  #endif
> -	case CONT_PMD_SHIFT:
> +	if (vma_shift =3D=3D CONT_PMD_SHIFT) {
>  		vma_shift =3D PMD_SHIFT;
> -		fallthrough;
> -	case PMD_SHIFT:
> -		if (fault_supports_stage2_huge_mapping(s2fd, PMD_SIZE))
> -			break;
> -		fallthrough;
> -	case CONT_PTE_SHIFT:
> +	if ((vma_shift =3D=3D PMD_SHIFT &&
> +	     !fault_supports_stage2_huge_mapping(s2fd, PMD_SIZE)) ||
> +	    vma_shift =3D=3D CONT_PTE_SHIFT) {
>  		vma_shift =3D PAGE_SHIFT;
>  		s2vi->max_map_size =3D PAGE_SIZE;
> -		fallthrough;
> -	case PAGE_SHIFT:
> -		break;
> -	default:
> -		WARN_ONCE(1, "Unknown vma_shift %d", vma_shift);
>  	}

[Severity: High]
Does the unmatched opening brace on `if (vma_shift =3D=3D CONT_PMD_SHIFT) {`
break the build when CONFIG_KVM is enabled?  The stray brace nests the
remainder of kvm_s2_resolve_vma_size() inside that branch and causes a
syntax error; although a later patch in the series, commit "arm64: Support
runtime folding of the pmd level", removes it, this commit and the
intermediate commits do not compile.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201015240.1017=
259-1-ericcurtin17@gmail.com?part=3D26
