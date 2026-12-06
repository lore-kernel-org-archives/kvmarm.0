Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796601266;
	b=K2xs6H87NYVTotBrAQxYZMc0a9oLLnk4Wwp+Y2kOQu5xIbk7hVetf3w5UIf+FiBrWHJj
	 a7iuZwAsor/0d7wj2iaYK+66BTz5OQiPtzA6VnqKVcH5xTRvo/9RYjZxQ9MQIeaH8VYGO
	 uCQZt/pYmu1l1JmKcta+dzOjGm/fKZLordmEkw/GdpJvwYIJ0jAO5Z0ftpOx1SdyKICir
	 kcljVu41ISUhJDRi0LG2qDNEXvRWnMyVFoHpWFSfkBnyDQelSnEJ417mgdGfFS4yMzQOK
	 uEEBoGE5BN22DwEWAvFC2sGLcbo2mSYkFgJkt53lKNLu9KSXrvWx+y7BDvI4SpUI6cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796601266;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=3++iZxAfeKXEK95nZ5WYWoUJ9Hx/t4HKLRVnnpkC0J0=;
	b=owB3Pp+IDfXTZo13dAOLRoVX/tvtJBsg2TqIXf0f7cG5bOjbQpEesDzJOsnRtIZSIJpG
	 pCxmlH34M4mCBvc1cssivOV9WSw5WnQrGFjgIefjt7lDqxDmzwAothH/39p+6FTEjux4V
	 3WiDtFuUtGsCG8T2tUc+nrOthuHJUlj7IXhrgNtIu/vzzJAV2pzHMmYUGptfC8JCwTKSE
	 kcSoruGyLldp8rngTReXZVzdC28yvtQD8mwOAZId3R+FT/+RsKU28yf0Ju6lXrygg/c83
	 Uh4msyw7Peq1BXm6Thx5CX4q9NL7xD+cdZHy73LU/GwNdM2FOGAl5LWCyefEQbJ3ITg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="f2R/LA/t";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DAEA8606A321
	for <kvmarm@lists.linux.dev>; Sun,  6 Dec 2026 23:54:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAEA8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=f2R/LA/t
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 23640497;
	Sun,  6 Dec 2026 15:54:22 -0800 (PST)
Received: from thinkpad-e142931.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id B36883F86F;
	Sun,  6 Dec 2026 15:54:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796601264; bh=Dg7Op41ubjJsnDrkWZxGibGHLsF+RGUVFnH7NmSrw6M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=f2R/LA/t/BcHLCWezJLujBMRO/yRV5XhHDkJAVuasWpIk63SjANDtm1UIqGzLg1P/
	 kYJ+JcoY01rO9M/Qb+ncvOQbH8y2VysamVGbGKZrfZh/3bqp/IzJ3AE2SOqtTWyEW8
	 RRQ1sElcZMfHzVm0iipN0QdAAEI43XQ+AmVCiTxU=
Date: Sun, 6 Dec 2026 23:54:08 +0000
From: Wei-Lin Chang <weilin.chang@arm.com>
To: Jia He <justin.he@arm.com>, Marc Zyngier <maz@kernel.org>, 
	Oliver Upton <oupton@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>
Cc: nd@arm.com, Joey Gouly <joey.gouly@arm.com>, 
	Steffen Eiden <seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Zenghui Yu <yuzenghui@huawei.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Sean Christopherson <seanjc@google.com>, 
	Shuah Khan <shuah@kernel.org>, Sascha Bischoff <Sascha.Bischoff@arm.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, Dan Carpenter <dan@pereq.eu>, 
	Yao Yuan <yaoyuan@linux.alibaba.com>, linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v3 1/2] KVM: arm64: Don't load hardware vCPU state before
 first run
Message-ID: <oqqh3xwyszpkern4hrpvrl6ydcl2c7sncito4p3c27smv5wvis@547m3aowjrbi>
References: <20261206031105.497206-1-justin.he@arm.com>
 <20261206031105.497206-2-justin.he@arm.com>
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
In-Reply-To: <20261206031105.497206-2-justin.he@arm.com>

On Sun, Dec 06, 2026 at 03:11:04AM +0000, Jia He wrote:
> KVM_PRE_FAULT_MEMORY and KVM_SET_VCPU_EVENTS call vcpu_load() before
> the first KVM_RUN, whereas arm64 only initialises sysreg_masks, trap
> configuration, vncr_tlb and nested vGIC state on the first KVM_RUN in
> kvm_arch_vcpu_run_pid_change().
> 
> Running the full vcpu_load() path early reads unsanitised guest sysregs
> and touches uninitialised nested state. For instance, if userspace
> clears ID_AA64MMFR4_EL1.NV_frac to 0 (so vncr_tlb is never allocated),
> sets HCR_EL2.NV=1 at EL1 and calls either ioctl, kvm_vcpu_load_hw_mmu()
> queues KVM_REQ_MAP_L1_VNCR_EL2. The first KVM_RUN then dereferences a
> NULL vncr_tlb in kvm_map_l1_vncr() with preemption disabled and
> kvm->mmu_lock held for read:
> 
>   [   73.636014] Unable to handle kernel NULL pointer dereference at virtual address 0000000000000078
>   [   73.801972] pc : kvm_map_l1_vncr+0x48/0x2d0
>   [   73.884820] Call trace:
>   [   73.887253]  kvm_map_l1_vncr+0x48/0x2d0 (P)
>   [   73.891422]  check_nested_vcpu_requests+0xb8/0x168
>   [   73.896200]  check_vcpu_requests+0x2a0/0x428
>   [   73.900458]  kvm_arch_vcpu_ioctl_run+0x2d8/0x6d8
>   [   73.905062]  kvm_vcpu_ioctl+0x388/0xaf0
> 
> Neither ioctl needs hardware vCPU state loaded before the first run.
> kvm_arch_vcpu_pre_fault_memory() only populates &kvm->arch.mmu and only
> needs generic vcpu_load() to set kvm_running_vcpu for dirty-ring
> tracking. KVM_SET_VCPU_EVENTS has nothing to put before the first run,
> and the first KVM_RUN loads the updated state.
> 
> Skip the arch vcpu_load()/vcpu_put() callbacks until vcpu_has_run_once()
> is true. In KVM_RUN, vcpu->pid is set under vcpu->mutex after
> kvm_arch_vcpu_run_pid_change() succeeds and before vcpu_load(). Also
> skip kvm_pmu_nested_transition() before the first run, otherwise
> KVM_SET_VCPU_EVENTS injecting a nested exception calls
> kvm_vcpu_pmu_restore_guest() while kvm_arch_vcpu_put() skips
> kvm_vcpu_pmu_restore_host(), leaking VHE PMU EL0 counter filtering.
> 
> With kvm_running_vcpu now set without VHE state on the CPU, an MMU
> notifier triggered during pre-faulting (e.g. by concurrent or direct
> reclaim) for another stage-2 MMU would cause VHE enter_vmid_context()/
> exit_vmid_context() to save and load vcpu->arch.hw_mmu even though it
> was never loaded. Use host_ctxt->__hyp_running_vcpu instead, matching
> nVHE.
> 
> Fixes: 34cfa9b3af17 ("KVM: arm64: Implement KVM_PRE_FAULT_MEMORY")
> Fixes: 5651590be08a ("KVM: arm64: Load the vcpu in KVM_SET_VCPU_EVENTS")
> Signed-off-by: Jia He <justin.he@arm.com>

[following v1's discussion]
Just sharing:
I don't really like this partial loading, e.g.
kvm_running_vcpu != __hyp_running_vcpu does not look clean to me, but I
struggle to find another way. I was thinking we could finalize the vCPU
before the vcpu_load()s in the two ioctls but that doesn't seem to work
as it gets hacky and affects API (because finalization can fail).

Thanks,
Wei-Lin Chang

> ---
>  arch/arm64/kvm/arm.c         | 17 +++++++++++++++--
>  arch/arm64/kvm/hyp/vhe/tlb.c |  3 ++-
>  arch/arm64/kvm/pmu-emul.c    |  2 +-
>  3 files changed, 18 insertions(+), 4 deletions(-)
> 
> diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
> index 21cd872ea394..a18e2ee26583 100644
> --- a/arch/arm64/kvm/arm.c
> +++ b/arch/arm64/kvm/arm.c
> @@ -811,6 +811,16 @@ static void pkvm_vcpu_load(struct kvm_vcpu *vcpu)
>  void kvm_arch_vcpu_load(struct kvm_vcpu *vcpu, int cpu)
>  {
>  	vcpu->cpu = cpu;
> +
> +	/*
> +	 * KVM_PRE_FAULT_MEMORY and KVM_SET_VCPU_EVENTS call vcpu_load()
> +	 * before the first KVM_RUN has finalised the VM and vCPU state in
> +	 * kvm_arch_vcpu_run_pid_change(). Neither needs the hardware vCPU
> +	 * state on the CPU.
> +	 */
> +	if (unlikely(!vcpu_has_run_once(vcpu)))
> +		return;
> +
>  	vcpu->arch.vcpu_ops->vcpu_load(vcpu);
>  
>  	if (!cpumask_test_cpu(cpu, vcpu->kvm->arch.supported_cpus))
> @@ -862,8 +872,11 @@ static void pkvm_vcpu_put(struct kvm_vcpu *vcpu)
>  
>  void kvm_arch_vcpu_put(struct kvm_vcpu *vcpu)
>  {
> -	vcpu->arch.vcpu_ops->vcpu_put(vcpu);
> -	vcpu_clear_on_unsupported_cpu(vcpu);
> +	if (likely(vcpu_has_run_once(vcpu))) {
> +		vcpu->arch.vcpu_ops->vcpu_put(vcpu);
> +		vcpu_clear_on_unsupported_cpu(vcpu);
> +	}
> +
>  	vcpu->cpu = -1;
>  }
>  
> diff --git a/arch/arm64/kvm/hyp/vhe/tlb.c b/arch/arm64/kvm/hyp/vhe/tlb.c
> index 33ac9a8c954e..98df0bb0a05c 100644
> --- a/arch/arm64/kvm/hyp/vhe/tlb.c
> +++ b/arch/arm64/kvm/hyp/vhe/tlb.c
> @@ -20,11 +20,12 @@ struct tlb_inv_context {
>  static void enter_vmid_context(struct kvm_s2_mmu *mmu,
>  			       struct tlb_inv_context *cxt)
>  {
> -	struct kvm_vcpu *vcpu = kvm_get_running_vcpu();
> +	struct kvm_vcpu *vcpu;
>  	u64 val;
>  
>  	local_irq_save(cxt->flags);
>  
> +	vcpu = host_data_ptr(host_ctxt)->__hyp_running_vcpu;
>  	if (vcpu && mmu != vcpu->arch.hw_mmu)
>  		cxt->mmu = vcpu->arch.hw_mmu;
>  	else
> diff --git a/arch/arm64/kvm/pmu-emul.c b/arch/arm64/kvm/pmu-emul.c
> index 388a6244e7b2..cea7ac065125 100644
> --- a/arch/arm64/kvm/pmu-emul.c
> +++ b/arch/arm64/kvm/pmu-emul.c
> @@ -1342,7 +1342,7 @@ void kvm_pmu_nested_transition(struct kvm_vcpu *vcpu)
>  	unsigned long mask;
>  	int i;
>  
> -	if (!vcpu->arch.pmu.created)
> +	if (!vcpu->arch.pmu.created || !vcpu_has_run_once(vcpu))
>  		return;
>  
>  	mask = __vcpu_sys_reg(vcpu, PMCNTENSET_EL0);
> -- 
> 2.34.1
> 
