Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.54.90.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797900563;
	b=Ne+A5KpCBpdtaUj+LQaBZnmpsmOkT+c0ciZBmZMrwSqWwHRdFt6jp2BADcCruThaQLZu
	 wIeAmqTuNRdrf0n0hBQz/VVBXdlmvTh3RsigNYHY/HfqVP3miQdoFHv472Ora37DmHlWN
	 yu93oTHPJCP1EOWwbz+zJcagtpiB8x/CVIY1DhpUCNGrWI5lQXfDGkbwSWqWgofYb2+fr
	 UW1MOxZQywdzhye3d7p12UrLuwyq6Sn/mc9mlIHiM0hMSizNYLjhgaZY1niAW3VCtKMTM
	 hNhI3qyIfCOetRCdyLvDB1zcCgSfKv+RQx+sj5y21800pzXHvwPCUw60Dr876hfOZBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797900563;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=115jJ14lqOBcHKq0pmOpK+0ljfUqKf5kV7tChE8K93U=;
	b=rlrEWA1cIuZFHMaVU1pEeOOgM0YYSgRu8sI4JD4O9Zsqvw388xmmQW+xMnnWkSj/Y28l
	 OHDnJz+2duMmdQH4w0pbTSw8t+/Fx+piW1WhxJy6fhNrVeTS2me084yg9wqCdmi96/Qfk
	 lRV6qDDFrPNbhHm0qyfkY8YtgeIKmVSa4uKwqac/cJaU7jRTu9BaoY046nL5U2G5PzxaW
	 OFyrna4nOQdOZ5ncDmrPUFiXkx5+fC/CC4I7aF9GijZh7CeOo6VeHOjzV4AHEVyzcKDd5
	 Bz9hmJFvY0WGSaqrcEaWhdMhm/uaIcKWk0AAfn1I/jNmPmskess+9+FW7/jaRxitEbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fujitsu.com;
	spf=pass smtp.mailfrom=fujitsu.com;
	dkim=pass header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=UMmXqTeq;
	arc=none smtp.remote-ip=207.54.90.47
Received: from esa1.hc1455-7.c3s2.iphmx.com (esa1.hc1455-7.c3s2.iphmx.com [207.54.90.47])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49102606A31A
	for <kvmarm@lists.linux.dev>; Tue, 22 Dec 2026 00:49:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49102606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=UMmXqTeq
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1797900563; x=1829436563;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=UCNq2/8ILU4T6sD6GS4eWYwK209PnfF4m3Im7mOHtvg=;
  b=UMmXqTeq8he40wWHQmwSE1O2qeZuSITYYYZ99mZL3mdJUepSUeHNhzHb
   f9Tjc97jc+imQOmL+z9LSXTeFcRvhi5GQGizZCoETmWQQ0A2/HIoNhNpw
   UeCscCrnEBCOuygyrewxtxLSAbMrAPbbOvMsdM6//CJDrhFj0u1E3FiBf
   9CerN7vPsX+vkEagChKHbc1fQCCMyAkokPQZr02D4PKDa0OfSjOTefkbw
   yW/ak5i5UBshB+bBzPdEfB++WpDAiModZYfWd18UIsPomFSIOQ84+SSuV
   LD4i0iF/x1bbee1qXVLVmEOofhReNoCGPjNviPH3tpULNPnZ457dQc4rO
   g==;
X-CSE-ConnectionGUID: EdFDqgT4RfiWCLMDYfdGvg==
X-CSE-MsgGUID: ij+TsghdRlmyhsgwM6Igfw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="266233433"
X-IronPort-AV: E=Sophos;i="6.29,118,1794841200"; 
   d="scan'208";a="266233433"
Received: from gmgwuk01.global.fujitsu.com ([172.187.114.235])
  by esa1.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 09:49:16 +0900
Received: from az2uksmgm4.o.css.fujitsu.com (unknown [10.151.22.201])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwuk01.global.fujitsu.com (Postfix) with ESMTPS id 4158C820722
	for <kvmarm@lists.linux.dev>; Tue, 22 Dec 2026 00:49:15 +0000 (UTC)
Received: from az2nlsmom2.o.css.fujitsu.com (unknown [10.150.26.200])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2uksmgm4.o.css.fujitsu.com (Postfix) with ESMTPS id EF7B71400352
	for <kvmarm@lists.linux.dev>; Tue, 22 Dec 2026 00:49:14 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.8.124.162])
	by az2nlsmom2.o.css.fujitsu.com (Postfix) with SMTP id DC3F71800118;
	Tue, 22 Dec 2026 00:49:05 +0000 (UTC)
Date: Tue, 22 Dec 2026 09:49:02 +0900
From: Kohei Enju <enju.kohei@fujitsu.com>
To: Zenghui Yu <zenghui.yu@linux.dev>
Cc: Tomohiro Misono <misono.tomohiro@fujitsu.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Marc Zyngier <maz@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Oliver Upton <oupton@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Vladimir Murzin <vladimir.murzin@arm.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	kvmarm@lists.linux.dev
Subject: Re: [PATCH v4 4/5] irqchip/gicv3: Add workaround for FUJITSU-MONAKA
 Erratum E#030003
Message-ID: <aynInJFN82O85Fx-@FCCLS0092175.localdomain>
References: <20261127-monaka-fix-for-upstream-v4-0-3395c415bbe4@fujitsu.com>
 <20261127-monaka-fix-for-upstream-v4-4-3395c415bbe4@fujitsu.com>
 <7c62cdcf-3c25-4b5d-8d79-c55ff76e6567@linux.dev>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <7c62cdcf-3c25-4b5d-8d79-c55ff76e6567@linux.dev>

Hi Zenghui,

On 12/21 22:34, Zenghui Yu wrote:
> On 11/27/26 1:36 PM, Tomohiro Misono wrote:
> > From: Kohei Enju <enju.kohei@fujitsu.com>
> > 
> > On affected FUJITSU-MONAKA CPUs, the erratum may occur when an SGI is
> > generated by writing to ICC_SGI0R_EL1, ICC_SGI1R_EL1, or ICC_ASGI1R_EL1,
> > if the operation races with CPU interface processing triggered by the
> > arrival of a higher-priority interrupt, an update to a pending
> > interrupt, or a transition of the PE to the Sleep state. When the
> > erratum occurs, the SGI is lost and the system register write does not
> > complete, causing the issuing core to hang.
> > 
> > Guest accesses to these registers are not affected by this erratum, as
> > they are trapped to EL2 and handled without issuing the affected system
> > register write.
> > 
> > Work around the erratum by writing 1 to the bit corresponding to the
> > target SGI INTID in GICR_ISPENDR0 of each target PE's GIC Redistributor,
> > instead of writing to the affected system registers.
> > 
> > Accessing a target PE's GICR_ISPENDR0 requires its Redistributor base to
> > have been discovered. Affected platforms conform to SBBR, which requires
> > PSCI for secondary CPU boot. They therefore do not use the ACPI Parking
> > protocol, which sends an IPI before the secondary CPU has initialized
> > its Redistributor. With PSCI, a secondary CPU discovers its
> > Redistributor before becoming an IPI target.
> > 
> > Signed-off-by: Kohei Enju <enju.kohei@fujitsu.com>
> > Signed-off-by: Tomohiro Misono <misono.tomohiro@fujitsu.com>
> > ---
> > Changes in v4:
> > - Fix unused variable 'gic_fujitsu_030003_erratum' warning.
> > 
> > Changes in v3:
> > - Remove the unnecessary DSB after writes to GICR_ISPENDR0.
> > - Fix build issue when CONFIG_ARM=y.
> > - Add an SoB of Tomohiro.
> > 
> > Changes in v2:
> > - Clarify the erratum description and document that virtual accesses are
> >   unaffected.
> > - Remove the gic_send_sgi_via_rdist() helper.
> > - Remove the write-count rationale.
> > - Use the CPU MIDR instead of the SoC ID for filtering.
> > ---
> >  Documentation/arch/arm64/silicon-errata.rst |  2 ++
> >  drivers/irqchip/irq-gic-v3.c                | 35 +++++++++++++++++++++++++++++
> >  2 files changed, 37 insertions(+)
> > 
> > diff --git a/Documentation/arch/arm64/silicon-errata.rst b/Documentation/arch/arm64/silicon-errata.rst
> > index 01db1b906ba4..e6bbc54208b1 100644
> > --- a/Documentation/arch/arm64/silicon-errata.rst
> > +++ b/Documentation/arch/arm64/silicon-errata.rst
> > @@ -403,6 +403,8 @@ stable kernels.
> >  +----------------+-----------------+-----------------+-----------------------------+
> >  | Fujitsu        | MONAKA          | E#030002        | FUJITSU_ERRATUM_030002      |
> >  +----------------+-----------------+-----------------+-----------------------------+
> > +| Fujitsu        | MONAKA GICv3/v4 | E#030003        | N/A                         |
> > ++----------------+-----------------+-----------------+-----------------------------+
> >  +----------------+-----------------+-----------------+-----------------------------+
> >  | ASR            | ASR8601         | #8601001        | N/A                         |
> >  +----------------+-----------------+-----------------+-----------------------------+
> > diff --git a/drivers/irqchip/irq-gic-v3.c b/drivers/irqchip/irq-gic-v3.c
> > index 94873646d46f..c28447966158 100644
> > --- a/drivers/irqchip/irq-gic-v3.c
> > +++ b/drivers/irqchip/irq-gic-v3.c
> > @@ -80,6 +80,8 @@ static DEFINE_STATIC_KEY_FALSE(gic_nvidia_t241_erratum);
> >  
> >  static DEFINE_STATIC_KEY_FALSE(gic_arm64_2941627_erratum);
> >  
> > +static __maybe_unused DEFINE_STATIC_KEY_FALSE(gic_fujitsu_030003_erratum);
> > +
> >  static struct gic_chip_data gic_data __read_mostly;
> >  static DEFINE_STATIC_KEY_TRUE(supports_deactivate_key);
> >  
> > @@ -240,6 +242,9 @@ static DEFINE_PER_CPU(bool, has_rss);
> >  #define gic_data_rdist()		(this_cpu_ptr(gic_data.rdists.rdist))
> >  #define gic_data_rdist_rd_base()	(gic_data_rdist()->rd_base)
> >  #define gic_data_rdist_sgi_base()	(gic_data_rdist_rd_base() + SZ_64K)
> > +#define gic_data_rdist_cpu(cpu)		(per_cpu_ptr(gic_data.rdists.rdist, cpu))
> > +#define gic_data_rdist_rd_base_cpu(cpu)	(gic_data_rdist_cpu(cpu)->rd_base)
> > +#define gic_data_rdist_sgi_base_cpu(cpu)	(gic_data_rdist_rd_base_cpu(cpu) + SZ_64K)
> 
> Nitpick: these macros can be better aligned if you write them as:

I see. I'll update in the next revision.

> 
> #define gic_data_rdist()		(this_cpu_ptr(gic_data.rdists.rdist))
> #define gic_data_rdist_rd_base()	(gic_data_rdist()->rd_base)
> #define gic_data_rdist_sgi_base()	(gic_data_rdist_rd_base() + SZ_64K)
> 
> #define gic_data_rdist_cpu(c)		(per_cpu_ptr(gic_data.rdists.rdist, c))
> #define gic_data_rdist_rd_base_cpu(c)	(gic_data_rdist_cpu(c)->rd_base)
> #define gic_data_rdist_sgi_base_cpu(c)	(gic_data_rdist_rd_base_cpu(c) + SZ_64K)
> 
> >  
> >  /* Our default, arbitrary priority value. Linux only uses one anyway. */
> >  #define DEFAULT_PMR_VALUE	0xf0
> > @@ -1388,6 +1393,16 @@ static void gic_ipi_send_mask(struct irq_data *d, const struct cpumask *mask)
> >  	 */
> >  	dsb(ishst);
> >  
> > +	if (static_branch_unlikely(&gic_fujitsu_030003_erratum)) {
> > +		for_each_cpu(cpu, mask) {
> > +			void __iomem *base = gic_data_rdist_sgi_base_cpu(cpu);
> > +
> > +			writel_relaxed(BIT(d->hwirq), base + GICR_ISPENDR0);
> > +		}
> > +
> > +		return;
> > +	}
> > +
> >  	for_each_cpu(cpu, mask) {
> >  		u64 cluster_id = MPIDR_TO_SGI_CLUSTER_ID(gic_cpu_to_affinity(cpu));
> >  		u16 tlist;
> > @@ -1874,6 +1889,18 @@ static bool gic_enable_quirk_rk3399(void *data)
> >  	return false;
> >  }
> >  
> > +#ifdef CONFIG_ARM64
> > +static bool gic_enable_quirk_fujitsu_030003(void *data)
> > +{
> > +	if (read_cpuid_implementor() != ARM_CPU_IMP_FUJITSU ||
> > +	    read_cpuid_part_number() != FUJITSU_CPU_PART_MONAKA)
> > +		return false;
> > +
> > +	static_branch_enable(&gic_fujitsu_030003_erratum);
> > +	return true;
> > +}
> > +#endif
> > +
> >  static bool rd_set_non_coherent(void *data)
> >  {
> >  	struct gic_chip_data *d = data;
> > @@ -1954,6 +1981,14 @@ static const struct gic_quirk gic_quirks[] = {
> >  		.mask	= 0xff000fff,
> >  		.init	= gic_enable_quirk_rk3399,
> >  	},
> > +#ifdef CONFIG_ARM64
> > +	{
> > +		.desc	= "GICv3: FUJITSU-MONAKA Erratum E#030003",
> > +		.iidr	= 0x0403043b,
> > +		.mask	= 0xffffffff,
> > +		.init	= gic_enable_quirk_fujitsu_030003,
> > +	},
> > +#endif
> >  	{
> >  	}
> >  };
> 
> Otherwise this looks good,
> 
> Reviewed-by: Zenghui Yu <zenghui.yu@linux.dev>

Thanks for reviewing.

Thanks,
Kohei
