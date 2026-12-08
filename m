Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728337;
	b=qm24GGtgTh4XLl96sm4nbITAaXmZF9xLyIR9P8VsSn4mauo9pD1AYeN6dsPCbpjsGhSR
	 ePibCy9NtF0N3L31NcOgJ15iTVE/9l59JLaIW2yFvccthyB2CFA61QNhPmdT3uJNFferw
	 3369/ugO9DtokbD3hV4bKgo1mVU1BAnGFKTvpf7jXW4nmJ5Evvs6f55ZHf0KCiA67oJPm
	 sTkIWjv12oKLstPkwuJtXaneGl07OuwDQVJyjPIvNLYM0cPAGzK9A72fUbSWXxHkg+ZuQ
	 kCNwN1TkRUOT8jxh24qA2HXXXz2hCnHDm8JIkY6lWXh5haCgvHnwmEKqwb/84Lle7fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728337;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=3f9JsFPi1kIZCH51AJZKKzE9H29QEEzapUgh9n74LBQ=;
	b=UTUWueIWOrmcq3CEjYY/sKPAy3DcxtGRgymJzaPRUt3NUqirP+iUC9gkdFNRqwQwcJhv
	 Ut+Jz6VLJulIkdvk6FwuiP3aPp9ie1GTay7GXTmTrzAdGhpeJXgUzX4vxJZGbgwqBGXR+
	 SkQi6Khjx97PABKptpl6E5jV3fFzzQDQPQAhwfOKDwnxTIKz/dGQ4z4P6FRPvNNZtgjUf
	 h/M7anaN/Icd+/mMzn+9TeHdv9WpXOSsaS6Vr1vv8W6RCyU+jUdi5NbS8R+iLrWBiT4jl
	 fgEmQPbGehCXRkNaMhYAQaLLrjneCtYsbz5hjvrsUZ9twz/5RHjvmFmHx+GNABk8U8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=BNLLdh+j;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 67041606A31D
	for <kvmarm@lists.linux.dev>; Tue,  8 Dec 2026 11:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67041606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=BNLLdh+j
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 870B41476;
	Tue,  8 Dec 2026 03:12:12 -0800 (PST)
Received: from thinkpad-e142931.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id E56713F86F;
	Tue,  8 Dec 2026 03:12:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796728335; bh=yueSlrOQcwJYDQm9qE/a9EEnsVHCAWy/vttdjvIDZf8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=BNLLdh+jVmxxNZzILAXBl2VEv+isxhwlf8T37mRxpD3rLhKMLxSmDFLjtyL2A7iCw
	 +Y4gvxrmfdC8lWVlu2s+INYN59pXy5en3mkjUbWdn5wS8VcyvuNOs4i89OoStl+rpU
	 ZHMkEyOUonJ5iUbuE4/nDLV0QfoUX7Z7fqHrk/wM=
Date: Tue, 8 Dec 2026 11:12:04 +0000
From: Wei-Lin Chang <weilin.chang@arm.com>
To: Colton Lewis <coltonlewis@google.com>, Marc Zyngier <maz@kernel.org>, 
	Oliver Upton <oupton@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Steffen Eiden <seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Zenghui Yu <yuzenghui@huawei.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] KVM: arm64: nv: Avoid duplicate guest stage-2
 mapping entries
Message-ID: <mfvprh56loblfqsot66kotvzndefpgrmk2cothbqzy7h464u4o@ogfvewmkuh4j>
References: <20261202001335.2306714-1-coltonlewis@google.com>
 <20261202001335.2306714-3-coltonlewis@google.com>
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
In-Reply-To: <20261202001335.2306714-3-coltonlewis@google.com>

On Wed, Dec 02, 2026 at 12:13:35AM +0000, Colton Lewis wrote:
> kvm_record_guest_s2_mapping() unconditionally inserts a new entry into
> both guest_s2_mappings interval trees. Parallel stage-2 faults on the
> same IPA or retries after -EAGAIN can therefore insert identical
> entries for the same nested and canonical IPA range.
> 
> Check mmu->guest_s2_mappings under guest_s2_tracking_lock before
> inserting, and free the new entry if an identical one is already
> present.
> 
> Signed-off-by: Colton Lewis <coltonlewis@google.com>
> ---
>  arch/arm64/kvm/nested.c | 29 +++++++++++++++++++++++++++++
>  1 file changed, 29 insertions(+)
> 
> diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
> index 3dcf2ea54873e..fafa7f5738776 100644
> --- a/arch/arm64/kvm/nested.c
> +++ b/arch/arm64/kvm/nested.c
> @@ -904,6 +904,30 @@ static unsigned long s2_mapping_to_nested_start(struct kvm_guest_s2_mapping *map
>  	return mapping->nested.start & ~S2_MMU_IDX_MASK;
>  }
>  
> +static bool guest_s2_mapping_exists(struct kvm_s2_mmu *mmu,
> +				    struct kvm_guest_s2_mapping *mapping)
> +{
> +	struct interval_tree_node *node;
> +

A local AI review spotted we can query just the starting point to avoid
ranges that have a different start. So:

> +	for (node = interval_tree_iter_first(&mmu->guest_s2_mappings,
> +					     mapping->nested.start,
> +					     mapping->nested.last);

					     mapping->nested.start here

> +	     node;
> +	     node = interval_tree_iter_next(node, mapping->nested.start,
> +					    mapping->nested.last)) {

					    mapping->nested.start here

I think it is correct.

Thanks,
Wei-Lin Chang

> +		struct kvm_guest_s2_mapping *curr;
> +
> +		curr = container_of(node, struct kvm_guest_s2_mapping, nested);
> +		if (curr->nested.start == mapping->nested.start &&
> +		    curr->nested.last == mapping->nested.last &&
> +		    curr->canonical.start == mapping->canonical.start &&
> +		    curr->canonical.last == mapping->canonical.last)
> +			return true;
> +	}
> +
> +	return false;
> +}
> +
>  void kvm_record_guest_s2_mapping(struct kvm_s2_mmu *mmu, gpa_t canonical_ipa,
>  				 gpa_t nested_ipa, size_t map_size,
>  				 struct kvm_guest_s2_mapping *mapping)
> @@ -924,6 +948,11 @@ void kvm_record_guest_s2_mapping(struct kvm_s2_mmu *mmu, gpa_t canonical_ipa,
>  	tag_s2_mapping_mmu(mapping, mmu);
>  
>  	guard(spinlock)(&kvm->arch.guest_s2_tracking_lock);
> +	if (guest_s2_mapping_exists(mmu, mapping)) {
> +		kfree(mapping);
> +		return;
> +	}
> +
>  	interval_tree_insert(&mapping->nested, &mmu->guest_s2_mappings);
>  	interval_tree_insert(&mapping->canonical, &kvm->arch.mmu.guest_s2_mappings);
>  }
> -- 
> 2.56.1.911.g883d8bcb20-goog
> 
