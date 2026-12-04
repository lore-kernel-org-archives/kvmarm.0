Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796408084;
	b=30Bj/1i0m47t5wMEPRmqu+96ZLiHLWncaF+tN8i7+zqvfa54G3E348N3QTpYh5ZtpttE
	 Cee1Z93j00Jjrgsrf99zivWiGqYBrIOn4+foImM9e+wTHG9eF2b6CaXLOoeU+5ffXeix0
	 YM6quUe/A+Oa/Kixt2T5dGCqTlsXpJtClk3chxF8QUKFo48YpKY+F1nCMgKFlucbm8EaD
	 VinKWoN6MMPKEMuLH9F6LKIL/Cm2hPn0yQWGkTqwwc0srw/9tfarPZLkQoiv6bkKCxjyN
	 5RyCsDpeanRLpjfIrDkT4wyisRv10Rzk2P6bKFcjEaqeytsiyv47NS1yftGH7lPN0yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408084;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=LI9j7U1uOupQppC0KdjqMuGFJRPaJFCSlAEtO6miPic=;
	b=Jsyj0rNY6R629Iw1SLqDlSLKrLqRvIix+nvyi5Xm8bF6V7/zVMr9OWmb7LkUVQawP10T
	 i1ZLrJKidnTRwZzD3zHLwKVdABFZxTObIXs7xM8phHIQrcwOLUGgYL519eq+xKYYvTHDo
	 vP3IWJdPLV9TMkYsstrqmIL/O03GIICFYZCW1hcJsvGplh/hryKgz7BwfQxBLCr0MpuCB
	 EiLgKdq6PdJudG6IwiTwMBPuAQcQUd+v5ITimo6OaDaWUM7ZERWFOHHDuw3KOe+q0B0dp
	 5h7//7Cs86IUgD+Lp0rRP4cV5q1DoxtGNqKVKB5LjzlOeE/jXO1XbKpNuhRyjsW1JKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=medAiMnj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F860606A322;
	Fri,  4 Dec 2026 18:14:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=medAiMnj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A2811F00A06;
	Fri,  4 Dec 2026 18:14:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796408083;
	bh=LI9j7U1uOupQppC0KdjqMuGFJRPaJFCSlAEtO6miPic=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=medAiMnjndSjOar3egYY2O436mqTYQEO40nlBOSjk2IikboqnARBcCz63nQC5l/XZ
	 Q/5vPaBJibpEMJdiqtfStOCYjyQ4p/wcLGiqHswRFfDYV/SRCo4iHKMrFacEoct/Op
	 SscVFGVeHl6/Zk2FiSJMgYYa6dhYu2gq68kFlGK+lGNrlA+q4WMbqVjkVFgeUYbDlr
	 7Amv2+K0bzW/Isqh5yvN2pXPTo8597nNVAXp6fLDhgTKxLTfRoc9lsQi6Z+/Wc9N+Q
	 s/fHcqpCgDS9/yuLVZ/SBmJ+1IG+C7izScmzIAejyyJ4g3bRDbHSz2g/zlGZJkiE52
	 Q4WL/dMUC3gNw==
Message-ID: <sashiko-outbox-250394@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] KVM: arm64: vgic-its: Bound PINTID during ITE table
 restore
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paolo Bonzini" <pbonzini@redhat.com>, kvm@vger.kernel.org
Cc: kvmarm@lists.linux.dev, "Oliver Upton" <oupton@kernel.org>, "Marc
 Zyngier" <maz@kernel.org>
In-Reply-To: <20261204175740.2153746-2-pbonzini@redhat.com>
References: <20261204175740.2153746-1-pbonzini@redhat.com>
 <20261204175740.2153746-2-pbonzini@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 18:14:42 +0000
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
- [Medium] KVM: arm64: vgic_its_restore_ite() rejects saved ITEs after
  PROPBASER shrink
--

commit 350aaf29f4addc9485e47e0e35ae2fc1cf8fd8eb
Author: Raghavendra Rao Ananta <rananta@google.com>

KVM: arm64: vgic-its: Bound PINTID during ITE table restore

This commit adds an upper-bound check against max_lpis_propbaser() for
lpi_id in vgic_its_restore_ite() during ITS table restore.

> diff --git a/arch/arm64/kvm/vgic/vgic-its.c b/arch/arm64/kvm/vgic/vgic-it=
s.c
> index 7e9b265b1f521..82f7d052efcb3 100644
> --- a/arch/arm64/kvm/vgic/vgic-its.c
> +++ b/arch/arm64/kvm/vgic/vgic-its.c
> @@ -2248,7 +2248,8 @@ static int vgic_its_restore_ite(struct vgic_its *it=
s, u32 event_id,
>  	if (!lpi_id)
>  		return 1; /* invalid entry, no choice but to scan next entry */
> =20
> -	if (lpi_id < VGIC_MIN_LPI)
> +	if (lpi_id < VGIC_MIN_LPI ||
> +	    lpi_id >=3D max_lpis_propbaser(kvm->arch.vgic.propbaser))
>  		return -EINVAL;

[Severity: Medium]
Can this check break KVM_DEV_ARM_ITS_RESTORE_TABLES on ITS tables
legitimately saved by KVM_DEV_ARM_ITS_SAVE_TABLES?

A guest can map an LPI with MAPTI under a larger GICR_PROPBASER.IDbits
and later shrink IDbits via vgic_mmio_write_propbase() on a vCPU with
LPIs disabled.  Shrinking dist->propbaser does not discard existing ITEs,
leaving an ITE with intid >=3D max_lpis_propbaser(propbaser).

vgic_its_save_ite() saves every mapped ITE without checking
max_lpis_propbaser(propbaser).  When userspace restores the shrunken
GICR_PROPBASER before KVM_DEV_ARM_ITS_RESTORE_TABLES, this check now
returns -EINVAL and aborts live migration or snapshot restore.

Skipping ITEs outside max_lpis_propbaser(propbaser) in vgic_its_save_ite()
and compute_next_eventid_offset() would preserve save/restore symmetry
while keeping this bound check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204175740.2153=
746-1-pbonzini@redhat.com?part=3D1
