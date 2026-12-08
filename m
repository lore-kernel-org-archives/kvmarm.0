Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736180;
	b=XswcmHs3MIDqt50Q2XawXeeZfa6Y/wP2LYEdwSsqPGlPAYkRQm1uB87cqeFYeU8P5wpO
	 TWQCKX0qrbNBb+jlnNephLEUfREKtXj3R2XpzgDnY/2YAOKZFKdGIsSTN/Rqu4BPDDg+w
	 MTpzAATgygrQQojcKPiTzd93j2aaEjfOHTNtSKu0BDBBooG/TSCBeyVsI9CKv5accQfqf
	 nXf0wLofLVlNThzHqbpPSDhsD3e+o3WpFyL8faq5HIF8uD4jkeUZG43jhiXolDZcs6W2r
	 0hsk/rHiwc6yLexq03YlLqFiUxc+MjioV6RQ26cDY1RtJ6d9d+H+dEyIhRxh/MFfgCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736180;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VugneIhGTf6/Zr8oIRx29SUNcvNNkHhNdXlSJuoCRw4=;
	b=iHpKSFBnK7eEgKqv/iPGj2KEz7EmfeE4yocYnDvIjP0Vm6CUQAmiKdlrjWw4Ocx62y01
	 dv7pa8C7PyT4TMTdWuMwGF8DQXDObOCzo5hQbtYBhwVDKm6QoBRTDobeh/NFlAPN6V6CW
	 kRE6hPFqM7WRoNt7HYvFIWqgnc8arNLvkM5CY7TtGm0slLFo18SMHGk1mqdBKPpzCx8Rw
	 7ZJZeqxMj1knuPN9rtXv5IJh/pjcKJvpWWD8oRZJdgIuteQILQVjURgFrYc0Pt37XVzx8
	 iB0UY/UoSqy+dR1CP+l5+V5MJwb9FlwJzYG1EdQyeTZs3OTO8fza5uXLsjEzq76nUDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bzN4SXL8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4DA4606A688
	for <kvmarm@lists.linux.dev>; Tue,  8 Dec 2026 13:23:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bzN4SXL8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A62E1F00936;
	Tue,  8 Dec 2026 13:23:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796736180;
	bh=VugneIhGTf6/Zr8oIRx29SUNcvNNkHhNdXlSJuoCRw4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bzN4SXL8TkQYcnyGyqkWvmdL4BBhcgttu+Zj/+m+hSv9rDf3ARR0VGwPdWVTw2GtY
	 5VxA5bJF+rF6I0KW7r9cCoddFkAOQ+lRXIKNJ+z0FG8LCFEa/PUsRFusy4gHJk0Nzg
	 ithcyGjxrReYguxkFyPhymi0zNmfHuKmZViaxZ5qprxuwbhLAIcOpNzcUc2v5f3PV4
	 AvhV1O5IjfEK4yKYNMD5ZFdEiPU8lP3X82eX0yQp4QF6uDJGTy9azWSRuYUacXO0te
	 I7PFyuUn+8AjuLLI3RYIS94I8E4VIArVt1yjfWEbQkWJkcEKdAa+0i5rPMu0h/ieuc
	 JKPdAniasIxaQ==
Message-ID: <sashiko-outbox-256615@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] irqchip/gic-v5: Replace the dead linear IST ID
 cap with a build-time check
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zenghui Yu" <yuzenghui@huawei.com>, kvmarm@lists.linux.dev
Cc: "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>
In-Reply-To: <20261208130904.643-3-yuzenghui@huawei.com>
References: <20261208130904.643-1-yuzenghui@huawei.com>
 <20261208130904.643-3-yuzenghui@huawei.com>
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
Date: Tue, 08 Dec 2026 13:23:00 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] irqchip/gic-v5: comment in gicv5_irs_init_ist() cites
  nonexistent macro
- [Low] irqchip/gic-v5: unconfirmed 14-bit MIN_LPI_ID_BITS cap in linear
  IST assert
--

commit b107a3a519ca9b4d81a6c9bba940084ef37f66a0
Author: Zenghui Yu <yuzenghui@huawei.com>

irqchip/gic-v5: Replace the dead linear IST ID cap with a build-time check

This commit removes the runtime KMALLOC_MAX_SIZE cap from
gicv5_irs_init_ist_linear() and replaces it with a build-time static_assert=
()
against the maximum linear IST size.

> diff --git a/drivers/irqchip/irq-gic-v5-irs.c b/drivers/irqchip/irq-gic-v=
5-irs.c
> index 9d60f474aa4f6..dec5a9abc5ad1 100644
> --- a/drivers/irqchip/irq-gic-v5-irs.c
> +++ b/drivers/irqchip/irq-gic-v5-irs.c

[ ... ]

> @@ -15,11 +14,22 @@
>  #include <linux/irqchip/arm-gic-v5.h>
> =20
>  /*
> - * Hardcoded ID_BITS limit for systems supporting only a 1-level IST
> - * table. Systems supporting only a 1-level IST table aren't expected
> - * to require more than 2^12 LPIs. Tweak as required.
> + * On hardware that only supports a 1-level IST, gicv5_irs_init_ist() as=
ks for
> + * at most max(LPI_ID_BITS_LINEAR, MIN_LPI_ID_BITS) LPI ID bits.
> + * LPI_ID_BITS_LINEAR is the hardcoded LPI_ID_BITS limit for such system=
s, which
> + * aren't expected to require more than 2^12 LPIs. MIN_LPI_ID_BITS is at=
 most 14
> + * as per the architecture, so currently the table is at most 256KB (with
> + * 16-byte ISTEs).
> + *
> + * On hardware with 2-level IST support, it uses a linear table only whe=
n the
> + * whole ID space fits in one L2 table. The table is then at most 64KB.
>   */
>  #define LPI_ID_BITS_LINEAR		12
> +#define GICV5_LINEAR_IST_ID_BITS_MAX	MAX(LPI_ID_BITS_LINEAR, 14)
> +
> +static_assert(GICV5_LINEAR_IST_SIZE(GICV5_LINEAR_IST_ID_BITS_MAX,
> +				    GICV5_IRS_IST_CFGR_ISTSZ_MAX) <=3D KMALLOC_MAX_SIZE,
> +	      "GICv5 linear IST does not fit in KMALLOC_MAX_SIZE");

[Severity: Low]
This question rests on an architecture detail that this review could not
confirm from the kernel source: can IRS_IDR2.MIN_LPI_ID_BITS encode 15 (the
maximum value of the 4-bit GICV5_IRS_IDR2_MIN_LPI_ID_BITS field), or does t=
he
GICv5 architecture cap it at 14?

gicv5_irs_init_ist() passes idr2_min_lpi_id_bits directly to max() without
clamping, and vgic_v5_irs_uaccess_write() only checks MIN_LPI_ID_BITS <=3D
ID_BITS.  If 15 is allowed, a 1-level-only IRS with MIN_LPI_ID_BITS =3D=3D =
15 and
16-byte ISTEs causes gicv5_irs_init_ist_linear() to allocate 512 KiB while
static_assert() only checks 256 KiB against KMALLOC_MAX_SIZE.

[ ... ]

> @@ -317,9 +313,9 @@ static int __init gicv5_irs_init_ist(struct gicv5_irs=
_chip_data *irs_data)
>  	 * number of IDs.
>  	 *
>  	 * For 1-level tables, we should support a number of bits that
> -	 * is >=3D min_lpi_id_bits but cap it to LPI_ID_BITS_LINEAR lest
> -	 * the level 1-table gets too large and its memory allocation
> -	 * may fail.
> +	 * is >=3D min_lpi_id_bits but default to LPI_ID_BITS_LINEAR to keep
> +	 * the table small. The worst case is checked at build time, see
> +	 * GICV5_IRS_LINEAR_MAX_ID_BITS.
>  	 */

[Severity: Low]
This comment refers to GICV5_IRS_LINEAR_MAX_ID_BITS, which does not exist;
the macro defined above and checked in static_assert() is
GICV5_LINEAR_IST_ID_BITS_MAX.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208130904.643-=
1-yuzenghui@huawei.com?part=3D2
