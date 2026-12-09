Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827636;
	b=XKXlLxFkKFArpW2I2Wb48Z8OGygscEr+RwJeue2cK5T8xVyEgaWQneel7FFbxnvLliqR
	 6N2WL0x5dcTDx6BAnDzJz61Z7PMUzhFSESKrADZ7PpMEV+rmFnTYZrLzwblb7QTcV4PCA
	 qUee6DfPYVq2alTi/AdKuOFkPO7xMtSRBdbp5Y1P4Jdt4i8pu8hLYNH/zNbD4vN0+ZPrc
	 mCJ4lZFBQOWOTStDmP8MymL/uWsNefuOsNwmfEixHpdxnnxR/w8/4av4w92O62piqYRHB
	 fHiUxaeAHOghIrHwQeWlkS+NhhXQoUYSUE0RVrYzm1HVmyO4qdgnwDuRLup6Fe3izGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827636;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=e3K8yHjbwhzE+WWEn7Au0kHKcvZ4GHk7+Qp8qXenlOk=;
	b=cs1rOUZclLgntId7TOjnTZWOBPUakP8p7T/6fjo+nn7Zwm5+2GsSZnw6ko6UrRFsf3pC
	 Fgf4rya89SrDivixsvLaUeuTCFAsPWc16pDeN+ZZjFS93LAdSIzHdY4EcM+PAYm/aDAb8
	 oJLFUQiLyZsjZurqdAh/LEtr8mMiBr39peH9Xqq4FwktdlLrQ6uzSx6d6BejEkGHJzac/
	 Pa2GsSZHsay9m62CTWpgJBucMynFxesjtD7z/nnAdyNpqbrtmIJVYYiIK4C8gEpRvd5vI
	 tKaZuDCC8Hxj5CAItUVJqH3jEwOLaRxyP//wD7aFA84v4k1r480rYHsfDrDGO7dlxQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=DN9Gagx4;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1F7D9606A32D;
	Wed,  9 Dec 2026 14:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F7D9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=DN9Gagx4
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5498B1476;
	Wed,  9 Dec 2026 06:47:12 -0800 (PST)
Received: from e142392.arm.com (e142392.arm.com [10.2.213.23])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 78F833F7B4;
	Wed,  9 Dec 2026 06:47:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796827635; bh=m6v+p9+hno+svb69XvEvzoXh2XVJvlndqZBV3i4c4ws=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=DN9Gagx47mLjl45sJ+jDc/4hciqrf77Y9da+3hUqUbXOhH9sK5ZikjDnTtEIi3rbJ
	 wT88Au/M1/AjlV48FKFcOJyv4tyJBgxSQqs8EQcKtazIe8azrKOMJxmE5lGyMLYBoZ
	 /ykXsWjsp4jBSRmnvH9MDgXKP5BNh0wZgXkYa2ww=
Date: Wed, 9 Dec 2026 14:47:05 +0000
From: Kristina =?utf-8?Q?Mart=C5=A1enko?= <kristina.martsenko@arm.com>
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, linux-efi@vger.kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	Linu Cherian <linu.cherian@arm.com>, Anshuman Khandual <anshuman.khandual@arm.com>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Hanjun Guo <guohanjun@huawei.com>, 
	Sudeep Holla <sudeep.holla@kernel.org>, Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Steffen Eiden <seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Zenghui Yu <yuzenghui@huawei.com>, Ard Biesheuvel <ardb@kernel.org>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, Jinqian Yang <yangjinqian1@huawei.com>, Zi Yan <ziy@nvidia.com>
Subject: Re: [RFC v2 07/13] ACPI: TLBI: Parse domains from table
Message-ID: <yexnhyozep6uknbjwe7dqz267snbvabkoqy635iwuyj4s3fluv@lehmqtac5iuy>
References: <20261126114936.864256-1-kristina.martsenko@arm.com>
 <20261126114936.864256-8-kristina.martsenko@arm.com>
 <sashiko-outbox-235472@kernel.org>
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
In-Reply-To: <sashiko-outbox-235472@kernel.org>

On Thu, Nov 26, 2026 at 12:04:36PM +0000, sashiko-bot@kernel.org wrote:
> > diff --git a/drivers/acpi/arm64/tlbi.c b/drivers/acpi/arm64/tlbi.c
> > new file mode 100644
> > index 0000000000000..1a4b591f8f706
> > --- /dev/null
> > +++ b/drivers/acpi/arm64/tlbi.c
> > @@ -0,0 +1,211 @@
> [ ... ]
> > +static int __init validate_tlbi_domains(void)
> > +{
> > +	u64 tlbididr = read_sanitised_ftr_reg(SYS_TLBIDIDR_EL1);
> > +	int domain_bits = FIELD_GET(TLBIDIDR_EL1_NIS, tlbididr);
> > +	int domain0_idx = -1;
> > +	int cpu;
> > +
> > +	if (domain_bits > 16)
> > +		return -EINVAL;
> > +
> > +	for (int i = 0; i < domain_count; i++) {
> > +		u16 max_domain_id = (1 << domain_bits) - 1;
> > +
> > +		if (domains[i].id > max_domain_id &&
> > +		    !cpumask_empty(domains[i].cpus))
> > +			return -EINVAL;
> > +
> > +		if (!domains[i].id)
> > +			domain0_idx = i;
> > +	}
> 
> [Severity: Low]
> This rests on an architecture and specification detail that could not be
> confirmed from the kernel source alone: can a system with FEAT_TLBID and
> TLBIDIDR_EL1.NIS == 0 validly present an ACPI TLBI table (for example,
> describing domain 0 alongside SMMU or Outer Shareable domains), 

Yes, that would be valid.

> and are TLBIP instructions permitted when NIS == 0?

Yes, they would be permitted (to domain 0 or to outer shareable domains).

> 
> __init_vtlbid_regs in arch/arm64/include/asm/el2_setup.h anticipates that
> TLBIDIDR_EL1.NIS can be 0 when ID_AA64MMFR4_EL1.TLBID is implemented.  If
> such a system presents a TLBI table, validate_tlbi_domains() only checks
> domain_bits > 16 and does not reject domain_bits == 0, 

We shouldn't reject that, as the table could validly contain just domain
0 (and possibly outer shareable domains).

> nor does it reject
> domains[i].id > max_domain_id when cpumask_empty(domains[i].cpus) is true.

We shouldn't reject that, as it could validly be an outer shareable
domain containing only SMMUs.

> In addition, duplicate id == 0 entries are not rejected and overwrite
> domain0_idx, so an earlier id == 0 entry covering only a subset of CPUs
> passes validation if the final id == 0 entry covers all possible CPUs.

That wouldn't cause problems at the moment, as each CPU would still get
domain 0 added to its domain mask. That said, it might be useful to
check for duplicate domain IDs more generally.

Thanks,
Kristina

