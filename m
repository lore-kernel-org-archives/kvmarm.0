Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815071;
	b=wd0TGq27HpDFi9O7WhXgN/OtzzyrvltdDaEJFx9wLl+4EDI06882ov66mbXe6H02bDDN
	 z9Jfi1Iy5NuZV/PO82EgYvIKMuOLaqrd4veI003EN22UNY3Ft/az5adXhBgML6ChB7Yyz
	 VTxxxQlT8SHx8r1ChZOgxj3ad0LaHZNa7YVMlmOZ6usOfcJb+Gq7D601JEvTC7ST1vmkm
	 Za6elBSdpwQvQC5/xuCHTfRtX/amEFk3nNTTDgYUAzRPCOJcX/n+4GqZtAMCAhKfp+POY
	 BKHIWRsdlZy6aBzXXnTZ99BK0OaENy4pBiRxeLDcmlpQg9yAi7x1uKEn/W3CS5OwS7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815071;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Mqls68OBRDoETKOw6zL0rWSZVdhJdZqsggT/jvyXtTo=;
	b=r5M8CRO5OETboV8GUEll3XiNti2earrRCd7rEzqJIcITb+d/vVO796W0Y2ysJGm23ycP
	 kV/kSdf2mzNXAGB3fNB2lsvM/wCy946whOJHAct0pQnYvCWWdRpCGdNqgtvSmS2M0o5xg
	 0Y7bG76AiQ32/rJPxN++Y7ubmYDzVKkQBK9lOHSETofIM81kP9y5+0rkQQi1jpa0CqCvJ
	 JKQa99twspNCZ8ME8oCrSPlyhxN12GUy79HPn3kT3nv2ffUEqt0Z6sKhmTbsaTwWWZ2Of
	 OBISeD/5IyvbDqOjtYD4cfcXf23ar2fGN+rUPar+/52y7Lu6vF+sQuAQa3nvdwA08Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bD1aOkO5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20F5F606A31D;
	Wed,  9 Dec 2026 11:17:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bD1aOkO5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91A221F0092B;
	Wed,  9 Dec 2026 11:17:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796815071;
	bh=Mqls68OBRDoETKOw6zL0rWSZVdhJdZqsggT/jvyXtTo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bD1aOkO5Ty1fq/up0Yif+JrQe1JLiuj8y7B/sTDTf/9R5xZUqYKMBAsK1rJcrHxV0
	 RyRn/nZJu0HRU4eNJUKPXcMiowjFneL5+5PLV3ZODISjOsNTdee0+SDc1dp89QJzsF
	 TpM1AJmzsByeQKZwtkf+MvfGT5Kw8/TKIyaLzUzKX71nED0Xd3KD2Y4iZ1ioipgyQK
	 Qe68Z9CvCCHtUXG+qsPUgqP794zEBZCuJv6psig7YksnHVjRi5u52DazURxD56pOMK
	 dmMe63fTqc8VH043JayMqqp5hmL8tjMbqf9PqOLah4n90xDhbkHQzOXYzaVmYq4g+L
	 +eS08oFObxQzA==
Date: Wed, 9 Dec 2026 12:17:45 +0100
From: Lorenzo Pieralisi <lpieralisi@kernel.org>
To: Zenghui Yu <yuzenghui@huawei.com>
Cc: linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org, maz@kernel.org, tglx@kernel.org,
	radu@rendec.net, sascha.bischoff@arm.com, oupton@kernel.org,
	fuad.tabba@linux.dev, joey.gouly@arm.com, seiden@linux.ibm.com,
	suzuki.poulose@arm.com, wangzhigang17@huawei.com
Subject: Re: [PATCH v3 2/2] irqchip/gic-v5: Replace the dead linear IST ID
 cap with a build-time check
Message-ID: <axk42VnJmO_C7KY4@red-moon>
References: <20261208130904.643-1-yuzenghui@huawei.com>
 <20261208130904.643-3-yuzenghui@huawei.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208130904.643-3-yuzenghui@huawei.com>

On Tue, Dec 08, 2026 at 09:09:04PM +0800, Zenghui Yu wrote:
> gicv5_irs_init_ist_linear() has a cap intended to keep the linear IST
> within the kmalloc() limit. It is broken in two ways:
> 
> (a) It adds @istsz instead of subtracting it when computing the ID bits;
> 
> (b) and it only updates its local lpi_id_bits, so the caller keeps using
>     the original, uncapped value when publishing the LPI ID space
>     (gicv5_init_lpis()).
> 
> The branch is dead code, though.
> 
> On 1-level-only HW, lpi_id_bits is at most max(LPI_ID_BITS_LINEAR,
> MIN_LPI_ID_BITS). We currently choose LPI_ID_BITS_LINEAR as 12; and
> MIN_LPI_ID_BITS is at most 14 as per the architecture. A table with 14 LPI
> ID bits and 16-byte ISTEs is 256KB, while KMALLOC_MAX_SIZE is 4MB on arm64
> with 4K pages and larger with 16K/64K pages.
> 
> On 2-level-capable HW, a linear table is used only when the whole ID space
> fits in one L2 table. The table is then at most 64KB, which is far smaller
> than KMALLOC_MAX_SIZE.
> 
> Rather than fixing the dead code, remove the cap and add a build-time
> assertion: the maximum possible linear table, derived from
> GICV5_LINEAR_IST_ID_BITS_MAX and the largest ISTE, must fit in
> KMALLOC_MAX_SIZE. This catches a future increase of LPI_ID_BITS_LINEAR or a
> page/MAX_ORDER configuration that would make the table too large.
> 
> Signed-off-by: Zenghui Yu <yuzenghui@huawei.com>
> ---
>  drivers/irqchip/irq-gic-v5-irs.c   | 38 +++++++++++++-----------------
>  include/linux/irqchip/arm-gic-v5.h |  1 +
>  2 files changed, 18 insertions(+), 21 deletions(-)
> 
> diff --git a/drivers/irqchip/irq-gic-v5-irs.c b/drivers/irqchip/irq-gic-v5-irs.c
> index 9d60f474aa4f..dec5a9abc5ad 100644
> --- a/drivers/irqchip/irq-gic-v5-irs.c
> +++ b/drivers/irqchip/irq-gic-v5-irs.c
> @@ -7,7 +7,6 @@
>  
>  #include <linux/acpi.h>
>  #include <linux/kmemleak.h>
> -#include <linux/log2.h>
>  #include <linux/of.h>
>  #include <linux/of_address.h>
>  
> @@ -15,11 +14,22 @@
>  #include <linux/irqchip/arm-gic-v5.h>
>  
>  /*
> - * Hardcoded ID_BITS limit for systems supporting only a 1-level IST
> - * table. Systems supporting only a 1-level IST table aren't expected
> - * to require more than 2^12 LPIs. Tweak as required.
> + * On hardware that only supports a 1-level IST, gicv5_irs_init_ist() asks for
> + * at most max(LPI_ID_BITS_LINEAR, MIN_LPI_ID_BITS) LPI ID bits.
> + * LPI_ID_BITS_LINEAR is the hardcoded LPI_ID_BITS limit for such systems, which
> + * aren't expected to require more than 2^12 LPIs. MIN_LPI_ID_BITS is at most 14

You should not mentioned 2^12 because you are making the check generic on the
macro value right ?

> + * as per the architecture, so currently the table is at most 256KB (with

Remove "currently" and I think you should also remove "at most 256KB" because
that depends on the static defined value.

The current values belong to the commit log, the comment is there to stay
and should be clear independently.

Make it generic and explain the reasoning behind it, that's it.

> + * 16-byte ISTEs).
> + *
> + * On hardware with 2-level IST support, it uses a linear table only when the

s/it uses/the driver opts into/

> + * whole ID space fits in one L2 table. The table is then at most 64KB.

"which is smaller than the size required in the linear table worst case scenario
outline above".

Lorenzo

>   */
>  #define LPI_ID_BITS_LINEAR		12
> +#define GICV5_LINEAR_IST_ID_BITS_MAX	MAX(LPI_ID_BITS_LINEAR, 14)
> +
> +static_assert(GICV5_LINEAR_IST_SIZE(GICV5_LINEAR_IST_ID_BITS_MAX,
> +				    GICV5_IRS_IST_CFGR_ISTSZ_MAX) <= KMALLOC_MAX_SIZE,
> +	      "GICv5 linear IST does not fit in KMALLOC_MAX_SIZE");
>  
>  static DEFINE_PER_CPU_READ_MOSTLY(struct gicv5_irs_chip_data *, per_cpu_irs_data);
>  static LIST_HEAD(irs_nodes);
> @@ -78,20 +88,6 @@ static int __init gicv5_irs_init_ist_linear(struct gicv5_irs_chip_data *irs_data
>  	n = max(5, lpi_id_bits + 1 + istsz);
>  
>  	l2istsz = BIT(n + 1);
> -	/*
> -	 * Check memory requirements. For a linear IST we cap the
> -	 * number of ID bits to a value that should never exceed
> -	 * kmalloc interface memory allocation limits, so this
> -	 * check is really belt and braces.
> -	 */
> -	if (l2istsz > KMALLOC_MAX_SIZE) {
> -		u8 lpi_id_cap = ilog2(KMALLOC_MAX_SIZE) - 2 + istsz;
> -
> -		pr_warn("Limiting LPI ID bits from %u to %u\n",
> -			lpi_id_bits, lpi_id_cap);
> -		lpi_id_bits = lpi_id_cap;
> -		l2istsz = KMALLOC_MAX_SIZE;
> -	}
>  
>  	ist = kzalloc(l2istsz, GFP_KERNEL);
>  	if (!ist)
> @@ -317,9 +313,9 @@ static int __init gicv5_irs_init_ist(struct gicv5_irs_chip_data *irs_data)
>  	 * number of IDs.
>  	 *
>  	 * For 1-level tables, we should support a number of bits that
> -	 * is >= min_lpi_id_bits but cap it to LPI_ID_BITS_LINEAR lest
> -	 * the level 1-table gets too large and its memory allocation
> -	 * may fail.
> +	 * is >= min_lpi_id_bits but default to LPI_ID_BITS_LINEAR to keep
> +	 * the table small. The worst case is checked at build time, see
> +	 * GICV5_IRS_LINEAR_MAX_ID_BITS.
>  	 */
>  	if (two_levels) {
>  		lpi_id_bits = idr2_id_bits;
> diff --git a/include/linux/irqchip/arm-gic-v5.h b/include/linux/irqchip/arm-gic-v5.h
> index 3489e285c90f..d35eb4d89fd9 100644
> --- a/include/linux/irqchip/arm-gic-v5.h
> +++ b/include/linux/irqchip/arm-gic-v5.h
> @@ -251,6 +251,7 @@
>  #define GICV5_IRS_IST_CFGR_ISTSZ_4	0b00
>  #define GICV5_IRS_IST_CFGR_ISTSZ_8	0b01
>  #define GICV5_IRS_IST_CFGR_ISTSZ_16	0b10
> +#define GICV5_IRS_IST_CFGR_ISTSZ_MAX	GICV5_IRS_IST_CFGR_ISTSZ_16
>  
>  #define GICV5_ISTE_SIZE(istsz)		BIT((istsz) + 2)
>  #define GICV5_LINEAR_IST_SIZE(id_bits, istsz)	\
> -- 
> 2.33.0
> 
