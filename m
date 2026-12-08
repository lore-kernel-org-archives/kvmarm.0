Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720588;
	b=f9aeBPPgsHo1PL2cd0nbGC9oc/sgnEp9B+Gw/uI0ilXwz7OfeO6fT92YCVzoq48nKhoy
	 eCvGJjesfATA8M7dRsUwLDC7X4S0YkZQIOrwbvqK4U/gfO/nhcdH2u2UMx/NYPKXdwsqA
	 6idiBF8U7HiAd8A9H9WKfPzqhUQXQRsDq06KogXGWoc/QChKP03ermaoWMOKvEpNXN2Xg
	 FF+xLaLEdEq9GftXVX2EqaVy0M7jfiy1lfqO604ad9p5NuzRgtENELapbXVFwpQWUEicf
	 bfuQi0qcdQDIbeCG0CE9Ht0h2hBpTSpNBPGRE7OooDdg1axLvWZG7AN4pGTUnZ9RRxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720588;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AvHsjM/lRj7+iqrVznLrhfBVYgLQQMwS5qjrG89duw8=;
	b=DIAgaN039lMcEOWv/2Hdn3Sob5FB+l6M2ceweHVzv6LZpoNV49Tces7x6hsJKXIM4pDO
	 lwbFiIJU+5isJ9ckMxJjMdVahluVUgQZznmrBPGI7q5JGaI98QX4sWV8VS8N8Z4VPnAgz
	 +2npGr2iegx5FPSr9UN6nr02JbjAq7TWIKbo233P8eEWpiwZduIw4cSLs0gA3IlNTLl5L
	 RsjQ+yU9KtwEuDb07a/T2nz7nI6pHa5rEq2gqHirN4Ct1H+jk23L95wQYbANlLqTlKnEe
	 pVOggYoX4kJqbGZV+GIaPveE0iEMvc3Py0pdMjOJmgApulAYi6qnKAAlMCfEMFs7ERw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i4am2nCM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 313F3606A31D
	for <kvmarm@lists.linux.dev>; Tue,  8 Dec 2026 09:03:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i4am2nCM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9758E1F0092B;
	Tue,  8 Dec 2026 09:03:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796720587;
	bh=AvHsjM/lRj7+iqrVznLrhfBVYgLQQMwS5qjrG89duw8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i4am2nCMfV3uTtlS5vrBUmvvzq4ptdx2TN4xZffUe2zDgk6LbAaxzGD4+z/vo1NFv
	 YhEL6voQxKSxW9Psky7IxAXxUxbxtAgfTy6QiTqdEffDMK6VdzTKpWyxdhAXmlp4Mq
	 S7UyZNG33QARmv+/WigbkNiISvLAyZxO2Kg8+6Ig8d2rGd5rTi7buaFg3sVbFBvLWU
	 GPXrMC2e/jP6ITOJFZYOXNjtj1UHGQpuFw7u3Jvzepe1pXO7A2tpOJEQ8pPf7nN17R
	 PNthmVMP+XNmKPgkzFNQD1EzGLa0pboLuHTX9rthw4kvZXIEb5v7NjHN5bjSQCjQgF
	 m5tsULn34UJiQ==
Message-ID: <sashiko-outbox-256033@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/4] KVM: arm64: Update the host's copy of a
 protected vCPU's mode on every exit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fuad Tabba" <fuad.tabba@linux.dev>
Cc: kvmarm@lists.linux.dev, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261208084618.2006915-4-fuad.tabba@linux.dev>
References: <20261208084618.2006915-1-fuad.tabba@linux.dev>
 <20261208084618.2006915-4-fuad.tabba@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 09:03:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] KVM: arm64: missing Fixes trailer for commit 872383bd12e1
--

commit 692a819795627450d24f055f6bc5daedd7dd7ccd
Author: Fuad Tabba <fuad.tabba@linux.dev>

> KVM: arm64: Update the host's copy of a protected vCPU's mode on every ex=
it
>
> The host's copy of a protected vCPU's PSTATE holds only the mode bits,
> with SErrors masked, but EL2 updates it only on WFx, system register
> and data abort exits, and leaves out PSR_MODE32_BIT. After any other
> exit the host reads an older mode, or what the VMM wrote before the
> vCPU first ran. These exits include the one that EL2 forces when it
> finds the guest in AArch32, after which the host tests the mode for
> AArch32.
>
> Update the copy on every exit, and include PSR_MODE32_BIT.
>
> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>

[Severity: Low]
This fixes a regression introduced when protected guest exit marshalling
stopped copying the full vCPU context on every exit and masked out
PSR_MODE32_BIT in pvm_host_pstate().  Should this include:

  Fixes: 872383bd12e1 ("KVM: arm64: Add per-EC entry/exit state marshalling=
 for protected guests")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208084618.2006=
915-1-fuad.tabba@linux.dev?part=3D3
