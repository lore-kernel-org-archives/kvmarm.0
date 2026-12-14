Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259951;
	b=WLiQYUjQokLgsDmZltdNVsxA0/ONdJRtLb1EYBobY8SxeoSZRFdD8V45/XytiWdwNrLG
	 MPByval3nJGjJU7zV5U4yy5XGtpfHCl/epeq2vD4azbHhh+XLmC80QvAl8BrRFVESbCUa
	 jQ94rTuswg83Axb0ySFqgZ9D98Wllx7LwSP4Xu867sNyzKSjqRWdRDRGpdKaYLUjeNYHg
	 uB+QxFHAkXQiPZ+vQxzCjEPlPFkk5RdrX+xPWhcL/4w/ZYYsE676fgTcil5qtWVSmWyZb
	 OFLYp11fA33pDRICyOpf+8vlaTJz/66TLUXzaCBTrGbY7smy/iUAxYU8F/g1Bnno0lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259951;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding;
	bh=ca1RCqgUSVncSBcBJ5m0tWphmbGBMrp1T6Zq3zF9oOY=;
	b=mFQM4J0smkIl/J/9eigB63/70HPUp4melULbZPYjGepF+bT0yupWAzx00Yedjl871e0T
	 nyLs5ghhrOVg59yFd3myau4Yaz3hZvCvPTvdOCdOAcGUAn+NvA2orAxo9diu8IwixOpgo
	 RF6g5LfYcbvHELoeUSWtuS3+WqOZDxsU4aylli9NdQE9vSfpzmNgimDoNjfEkyTTdbjF6
	 E7fOTx5qi9uVYrFqYq3irFN6sMREGM7udbbl+LE9mUKDYgQro94/Bp0bqrCeZgXuDM+Gy
	 oLE/+OJH5FHuR9fzBe6ZiP3DprP/KZ/wPTB39JDRch1r0nXolc5z9H5vuu+AMSQNzdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="au/LroTV";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CD2B4606A6A2
	for <kvmarm@lists.linux.dev>; Mon, 14 Dec 2026 14:52:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD2B4606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=au/LroTV
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 594CB1476;
	Mon, 14 Dec 2026 06:52:27 -0800 (PST)
Received: from LeoBrasDK.cambridge.arm.com (LeoBrasDK.cambridge.arm.com [10.2.212.21])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 4F74F3F628;
	Mon, 14 Dec 2026 06:52:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797259950; bh=u5e8QrhgimJ/RiQUMUVKNB6f+uVpSSVXnHG0HL+wtEk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=au/LroTV6puQ3/AQqbrW+AgyeiaJ+0DK4VYJsuxTN44NrytZawx/BRhlSDjb8uycC
	 cpNIC4oogSeKo1tZapp1KzEl00diODHXrAsZUkpqRG00JU5MYMHjxZWiofP9gwiAmX
	 JZPJHtYI9Af2RSg1nh2IbcTaaU7ZzXOBSblMzYiI=
From: Leonardo Bras <leo.bras@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Leonardo Bras <leo.bras@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev
Subject: Re: [RFC PATCH 1/1] KVM: arm64: nv: TLBI shadow stage2 after write-protection
Date: Mon, 14 Dec 2026 14:52:22 +0000
Message-ID: <ayACpmmbR8Ek_vVn@LeoBrasDK>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209172720.3677984-2-leo.bras@arm.com>
References: <20261209172720.3677984-2-leo.bras@arm.com>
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
Content-Transfer-Encoding: 8bit

On Wed, Dec 09, 2026 at 05:27:18PM +0000, Leonardo Bras wrote:
> When dirty-tracking is enabled for an L1 guest, write-protection routines
> call kvm_nested_s2_wp() to make every shadow Stage-2 entry read-only as
> well. That forces a nested guest to fault on writes, allowing the host
> to mark dirty the corresponding L1 page.
> 
> However, another CPU running a nested vCPU may retain a writable shadow
> Stage-2 translation in its TLB, allowing writes to L1 memory to escape
> dirty tracking.
> 
> Fix that by issuing a TLBI for each shadow Stage-2 VMID after
> write-protecting its mappings, ensuring no CPU retains stale writable TLB
> entries.
> 
> Fixes: ec14c272408a ("KVM: arm64: nv: Unmap/flush shadow stage 2 page tables")
> Signed-off-by: Leonardo Bras <leo.bras@arm.com>
> ---
>  arch/arm64/kvm/nested.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
> index 78d5b18dbd2d..14f774075f2f 100644
> --- a/arch/arm64/kvm/nested.c
> +++ b/arch/arm64/kvm/nested.c
> @@ -1377,12 +1377,14 @@ void kvm_nested_s2_wp(struct kvm *kvm)
>  		return;
>  
>  	for (i = 0; i < kvm->arch.nested_mmus_size; i++) {
>  		struct kvm_s2_mmu *mmu = kvm->arch.nested_mmus[i];
>  
> -		if (kvm_s2_mmu_valid(mmu))
> +		if (kvm_s2_mmu_valid(mmu)) {
>  			kvm_stage2_wp_range(mmu, 0, kvm_phys_size(mmu));
> +			__kvm_tlb_flush_vmid(mmu);
> +		}
>  	}
>  
>  	kvm_invalidate_vncr_ipa_all(kvm);
>  }
>  
> -- 
> 2.56.1
> 

Update on this:
Sashiko detected that this could make a lot of tlbi when using 
manual_protect_and_init_set() when using dirty-trancking. 

While this is true, this is the simplest fix for dirty tracking an nested 
hypervisor with underlying nested guests.

I am currently working on a proper fix (that won't be terrible on above 
scenario) but AFAICS it will require some changes in core kvm code as well, 
so maybe it takes longer to get merged.

Thanks!
Leo 
