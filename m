Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518927;
	b=RQEvrE5y3MMHVPIesm6/5z6gd8FZfAAHeohWCfcMigRXsfTdhUnkWmLX4+OgWStVh0oE
	 x1YTGLlLRNt1yP2GTj9Ez/LsRoiI4wpNzh2ofhj39HSiL707RWJ0tih6pRnZmSw1FUVKx
	 iJGit9FJoDYX0KNrak+FQog0jEeflVDNXnFkx6O4/WWYBvxnqMlUP4MOx9008GzmEw7/L
	 Wkkaw90w2A6tIeds1I6IepUk2GxK1UEge+OYYLXsuLV2UobperP3QW/IYsIk6JXu6TV/k
	 jfeqDVXckPbIaED2VPFVsnJBLvH2ux5T9azgTK3Q/WQpxHyxckmrZmp2bFPlLmZo6Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518927;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=f9qOfzFenWR3XgvzgkjDLB8qFclxd2g8i5Me31gNhSs=;
	b=Z3LLhK5k6PlHnM9YSFdXC0MI2YB2n3DX2BEI+AW3qQctYRaw2m1druaNtz4RvsBC3BBg
	 Avl45hOJ0CrucEstUPzZaRYMZub1Uk4W2UMzN1sCeLwrAHzJmVEM5WFJLuRGFq1udOKwB
	 hiGR6wNYNSElPYLBMZ8PvKIMBBcXUPYi5BTPE1j7x9BB1fjs6cntxE6vjPp+7g7YLkcAq
	 /2cZTKDQiFWnVnoqefEZ7XjlWadRbVIw53PUBXkII26AfycDjzCMKYhjPT74lJC0+OmWo
	 BmK/2mP69F0qmw2BS6W2kVi1BC9QaLaw2+8PCqx0glFLpxx9GlvGi4FU2/rIAfC9gQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=eC8AxDv4;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AE72F606A32F
	for <kvmarm@lists.linux.dev>; Thu, 17 Dec 2026 14:48:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE72F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=eC8AxDv4
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 091951476;
	Thu, 17 Dec 2026 06:48:43 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 39DAF3F628;
	Thu, 17 Dec 2026 06:48:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797518925; bh=Z8oMygz0rHKkdNBZJHwe9yQ6nMw+Yg9gOGKmQfV0gyM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=eC8AxDv4o9DAFHtpbh/EJxIwgVJadfo8peoMaDaYKfSaRZu3QOyHrCc+G7gsywMfp
	 xS6aarIf53wsMnbrUQ6HlGnbiTyq4xdFTNoPonJnCRxj40Q9jKBMbWC3GC4lNwniZ/
	 MVuT2vbzqKahdhd6wwoAwMaNZD4CZnws0LbxOQHk=
Date: Thu, 17 Dec 2026 14:48:40 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>, Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Steven Price <steven.price@arm.com>,
	Peter Collingbourne <peter@pcc.me.uk>,
	Cornelia Huck <cohuck@redhat.com>,
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org, Fuad Tabba <tabba@google.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH] KVM: arm64: Set PG_mte_tagged before copying MTE tags
 from userspace
Message-ID: <ayP2SLAwiqI9zdOa@arm.com>
References: <20261124110213.587871-1-fuad.tabba@linux.dev>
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
In-Reply-To: <20261124110213.587871-1-fuad.tabba@linux.dev>

On Tue, Nov 24, 2026 at 11:02:13AM +0000, Fuad Tabba wrote:
> KVM_ARM_MTE_COPY_TAGS takes PG_mte_lock on a page's first tagging, and
> sets PG_mte_tagged only after copying the tags in from userspace.
> However, that copy faults on the same page if the VMM passes a PROT_MTE
> mapping of the page as the tags buffer. The fault then spins forever in
> mte_sync_tags(), waiting for PG_mte_tagged to be set.
> 
> Call sanitise_mte_tags() before the copy, so that PG_mte_tagged is
> already set if the copy faults. The ioctl calls it holding a reference
> on the page rather than kvm->mmu_lock, and either keeps the page from
> being freed. A racing vCPU fault or __set_ptes() then finds the page
> tagged and doesn't touch its tags. The guest and the VMM can read
> cleared tags from the page until the copy finishes.
> 
> Fixes: d77e59a8fccde ("arm64: mte: Lock a page for MTE tag initialisation")
> Reported-by: Catalin Marinas <catalin.marinas@arm.com>
> Closes: https://lore.kernel.org/all/auPCV6VdMEz4uZkK@arm.com/
> Cc: stable@vger.kernel.org
> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>

Completely forgot about this.

> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index a0d4981ebb998..9365d83a646d7 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c
> @@ -1598,11 +1598,10 @@ static int get_vma_page_shift(struct vm_area_struct *vma)
>   * able to see the page's tags and therefore they must be initialised first. If
>   * PG_mte_tagged is set, tags have already been initialised.
>   *
> - * Must be called with kvm->mmu_lock held to ensure the memory remains mapped
> - * while the tags are zeroed.
> + * The caller must hold kvm->mmu_lock or a reference on the page, so that the
> + * page isn't freed while the tags are zeroed.
>   */
> -static void sanitise_mte_tags(struct kvm *kvm, kvm_pfn_t pfn,
> -			      unsigned long size)
> +void sanitise_mte_tags(struct kvm *kvm, kvm_pfn_t pfn, unsigned long size)

Nit: since it's no longer static, should we add some kvm_ prefix? Well,
it wouldn't be the first arm64 KVM function without a prefix. Either
way:

Reviewed-by: Catalin Marinas <catalin.marinas@arm.com>
