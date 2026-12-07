Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631652;
	b=ZOVt2nkuzSvX4pb0XcnOn//RDtWeJpT/BCl0t2BDzNODCjK4cI78baOhn6SnrzF/Uv9z
	 PRLWTaHlUxj7OydVLk9CEur962Q3irbZDYxfDreoPhPiLSl2DdEkagAnxfuubGOgds1sZ
	 gxj+J5FG5QfAInu2NnN38De9dRAa4kr/Cr3JRyxuIvAWllzx6yLu9LWELzsd1TtDteo4Z
	 hAujPi7Soj3KVXTXdv1Yo4katqFP8FqQvUPJ56W2oUgsoqjm71Ynu39r4KkAjm4bTEyC5
	 KFpZDAfUgo9v32iEEXwQ7zM9HFAJa0GSi99R+DQPE5fJr3W44JFRsfIvWfpHc3FUDBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631652;
	h=Received:DKIM-Signature:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-SA-Exim-Connect-IP:X-SA-Exim-Rcpt-To:X-SA-Exim-Mail-From:
	 X-SA-Exim-Scanned;
	bh=TSOzhGM00lt7DVig2s850sk7VY/5nl81MWEhOSYXrZY=;
	b=GXNUB5a5xeLDHAuKAE3BudFwiVEqiwcM1Wl6bcnLcIMcny1yIehKg06cwCwBPEtWW7zY
	 u0vihpZ8dzYNb6nuzXQzevdjCPVI/hWTd8MXUebCB78sgij6L6eWHFLYIPDZMed/h8zDj
	 l2eJ+IvASUZfh5NIFy+Pt2hC9da0nmpqlsljYt9YqSLefNm91qEXUGmHr2mpd+rmBxsrc
	 B/ERuVunpYizkV1luPV+y7xKMEqZiYAIfQ3BHGblJEIdKMj5IDkDEO7WmVTHHLp5Rj/bC
	 Vh3c+pzAyLQRJvwHtBMPE2L1QhNE1A7ZyVy2iK0TnUgdqPxLvUO/MwhqgQdqgcKFQZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dTP4Dm+s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBF2F606A321;
	Mon,  7 Dec 2026 08:20:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dTP4Dm+s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D9741F00A18;
	Mon,  7 Dec 2026 08:20:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796631651;
	bh=TSOzhGM00lt7DVig2s850sk7VY/5nl81MWEhOSYXrZY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=dTP4Dm+sdQkIBN/s4RL8PyAf7X10DYQXTvaxEqXFDJn30R0k//rPIGtHgQI3BIKWe
	 EAPvNlYYiYpRkdaaSX5Dp/kpPS0Y17N1bT/cLQfWzre8seXaa6CVfpzIGT3WpVToA7
	 sgn2WuQK/NHDRqBnowTsH56XLsHzlYoCQe8KR5sagMhd7pcGFusgzalnLf2kT/iUru
	 3bt87wymRaqW0QNoXSMpPUXfCk4Nvh32fVL6HHodthklV6BKPCfU9di2cMltZspISX
	 uI0Ire8BlfNHDDTkWEugTJCTRcPGT4ytVAwQEM5HYLbybcge3qhvdhvwPrwgzaB+hf
	 r12dKd5F6PfKA==
Received: from sofa.misterjones.org ([185.219.108.64] helo=goblin-girl.misterjones.org)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xaTxo-000000081Fw-41Pw;
	Mon, 07 Dec 2026 08:20:49 +0000
Date: Mon, 07 Dec 2026 08:20:48 +0000
Message-ID: <86jyllwlgf.wl-maz@kernel.org>
From: Marc Zyngier <maz@kernel.org>
To: Justin He <Justin.He@arm.com>
Cc: Wei Lin Chang <WeiLin.Chang@arm.com>,
	Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	nd <nd@arm.com>,
	Joey Gouly <Joey.Gouly@arm.com>,
	Steffen Eiden
	<seiden@linux.ibm.com>,
	Suzuki Poulose <Suzuki.Poulose@arm.com>,
	Zenghui Yu
	<yuzenghui@huawei.com>,
	Catalin Marinas <Catalin.Marinas@arm.com>,
	Will
 Deacon <will@kernel.org>,
	Mark Rutland <Mark.Rutland@arm.com>,
	Paolo Bonzini
	<pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan
	<shuah@kernel.org>,
	Sascha Bischoff <Sascha.Bischoff@arm.com>,
	Lorenzo
 Stoakes <ljs@kernel.org>,
	Dan Carpenter <dan@pereq.eu>,
	Yao Yuan
	<yaoyuan@linux.alibaba.com>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>,
	"kvmarm@lists.linux.dev"
	<kvmarm@lists.linux.dev>,
	"linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"linux-kselftest@vger.kernel.org" <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH v3 1/2] KVM: arm64: Don't load hardware vCPU state before first run
In-Reply-To: <AS2PR08MB97865C5B146B6474A85C7CD4F7572@AS2PR08MB9786.eurprd08.prod.outlook.com>
References: <20261206031105.497206-1-justin.he@arm.com>
	<20261206031105.497206-2-justin.he@arm.com>
	<oqqh3xwyszpkern4hrpvrl6ydcl2c7sncito4p3c27smv5wvis@547m3aowjrbi>
	<AS2PR08MB97865C5B146B6474A85C7CD4F7572@AS2PR08MB9786.eurprd08.prod.outlook.com>
User-Agent: Wanderlust/2.15.9 (Almost Unreal) SEMI-EPG/1.14.7 (Harue)
 FLIM-LB/1.14.9 (=?UTF-8?B?R29qxY0=?=) APEL-LB/10.8 EasyPG/1.0.0 Emacs/30.1
 (aarch64-unknown-linux-gnu) MULE/6.0 (HANACHIRUSATO)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0 (generated by SEMI-EPG 1.14.7 - "Harue")
Content-Type: text/plain; charset=US-ASCII
X-SA-Exim-Connect-IP: 185.219.108.64
X-SA-Exim-Rcpt-To: Justin.He@arm.com, WeiLin.Chang@arm.com, oupton@kernel.org, fuad.tabba@linux.dev, nd@arm.com, Joey.Gouly@arm.com, seiden@linux.ibm.com, Suzuki.Poulose@arm.com, yuzenghui@huawei.com, Catalin.Marinas@arm.com, will@kernel.org, Mark.Rutland@arm.com, pbonzini@redhat.com, seanjc@google.com, shuah@kernel.org, Sascha.Bischoff@arm.com, ljs@kernel.org, dan@pereq.eu, yaoyuan@linux.alibaba.com, linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, linux-kernel@vger.kernel.org, kvm@vger.kernel.org, linux-kselftest@vger.kernel.org
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false

On Mon, 07 Dec 2026 01:07:33 +0000,
Justin He <Justin.He@arm.com> wrote:
> 
> Hi Wei-Lin,
> 
> Thanks for taking a look.
> 
> > -----Original Message-----
> > From: Wei-Lin Chang <weilin.chang@arm.com>
> > Sent: Monday, December 7, 2026 7:54 AM
> > To: Justin He <Justin.He@arm.com>; Marc Zyngier <maz@kernel.org>; Oliver
> > Upton <oupton@kernel.org>; Fuad Tabba <fuad.tabba@linux.dev>
> > Cc: nd <nd@arm.com>; Joey Gouly <Joey.Gouly@arm.com>; Steffen Eiden
> > <seiden@linux.ibm.com>; Suzuki Poulose <Suzuki.Poulose@arm.com>;
> > Zenghui Yu <yuzenghui@huawei.com>; Catalin Marinas
> > <Catalin.Marinas@arm.com>; Will Deacon <will@kernel.org>; Mark Rutland
> > <Mark.Rutland@arm.com>; Paolo Bonzini <pbonzini@redhat.com>; Sean
> > Christopherson <seanjc@google.com>; Shuah Khan <shuah@kernel.org>;
> > Sascha Bischoff <Sascha.Bischoff@arm.com>; Lorenzo Stoakes
> > <ljs@kernel.org>; Dan Carpenter <dan@pereq.eu>; Yao Yuan
> > <yaoyuan@linux.alibaba.com>; linux-arm-kernel@lists.infradead.org;
> > kvmarm@lists.linux.dev; linux-kernel@vger.kernel.org; kvm@vger.kernel.org;
> > linux-kselftest@vger.kernel.org
> > Subject: Re: [PATCH v3 1/2] KVM: arm64: Don't load hardware vCPU state
> > before first run
> > 
> > On Sun, Dec 06, 2026 at 03:11:04AM +0000, Jia He wrote:
> > > KVM_PRE_FAULT_MEMORY and KVM_SET_VCPU_EVENTS call vcpu_load()
> > before
> > > the first KVM_RUN, whereas arm64 only initialises sysreg_masks, trap
> > > configuration, vncr_tlb and nested vGIC state on the first KVM_RUN in
> > > kvm_arch_vcpu_run_pid_change().
> > >
> > > Running the full vcpu_load() path early reads unsanitised guest sysregs
> > > and touches uninitialised nested state. For instance, if userspace
> > > clears ID_AA64MMFR4_EL1.NV_frac to 0 (so vncr_tlb is never allocated),
> > > sets HCR_EL2.NV=1 at EL1 and calls either ioctl, kvm_vcpu_load_hw_mmu()
> > > queues KVM_REQ_MAP_L1_VNCR_EL2. The first KVM_RUN then
> > dereferences a
> > > NULL vncr_tlb in kvm_map_l1_vncr() with preemption disabled and
> > > kvm->mmu_lock held for read:
> > >
> > >   [   73.636014] Unable to handle kernel NULL pointer dereference at virtual
> > address 0000000000000078
> > >   [   73.801972] pc : kvm_map_l1_vncr+0x48/0x2d0
> > >   [   73.884820] Call trace:
> > >   [   73.887253]  kvm_map_l1_vncr+0x48/0x2d0 (P)
> > >   [   73.891422]  check_nested_vcpu_requests+0xb8/0x168
> > >   [   73.896200]  check_vcpu_requests+0x2a0/0x428
> > >   [   73.900458]  kvm_arch_vcpu_ioctl_run+0x2d8/0x6d8
> > >   [   73.905062]  kvm_vcpu_ioctl+0x388/0xaf0
> > >
> > > Neither ioctl needs hardware vCPU state loaded before the first run.
> > > kvm_arch_vcpu_pre_fault_memory() only populates &kvm->arch.mmu and
> > only
> > > needs generic vcpu_load() to set kvm_running_vcpu for dirty-ring
> > > tracking. KVM_SET_VCPU_EVENTS has nothing to put before the first run,
> > > and the first KVM_RUN loads the updated state.
> > >
> > > Skip the arch vcpu_load()/vcpu_put() callbacks until vcpu_has_run_once()
> > > is true. In KVM_RUN, vcpu->pid is set under vcpu->mutex after
> > > kvm_arch_vcpu_run_pid_change() succeeds and before vcpu_load(). Also
> > > skip kvm_pmu_nested_transition() before the first run, otherwise
> > > KVM_SET_VCPU_EVENTS injecting a nested exception calls
> > > kvm_vcpu_pmu_restore_guest() while kvm_arch_vcpu_put() skips
> > > kvm_vcpu_pmu_restore_host(), leaking VHE PMU EL0 counter filtering.
> > >
> > > With kvm_running_vcpu now set without VHE state on the CPU, an MMU
> > > notifier triggered during pre-faulting (e.g. by concurrent or direct
> > > reclaim) for another stage-2 MMU would cause VHE enter_vmid_context()/
> > > exit_vmid_context() to save and load vcpu->arch.hw_mmu even though it
> > > was never loaded. Use host_ctxt->__hyp_running_vcpu instead, matching
> > > nVHE.
> > >
> > > Fixes: 34cfa9b3af17 ("KVM: arm64: Implement KVM_PRE_FAULT_MEMORY")
> > > Fixes: 5651590be08a ("KVM: arm64: Load the vcpu in
> > KVM_SET_VCPU_EVENTS")
> > > Signed-off-by: Jia He <justin.he@arm.com>
> > 
> > [following v1's discussion]
> > Just sharing:
> > I don't really like this partial loading, e.g.
> > kvm_running_vcpu != __hyp_running_vcpu does not look clean to me, but I
> > struggle to find another way. I was thinking we could finalize the vCPU
> > before the vcpu_load()s in the two ioctls but that doesn't seem to work
> > as it gets hacky and affects API (because finalization can fail).
> 
> I agree, the split between kvm_running_vcpu and __hyp_running_vcpu on
> VHE isn't graceful. I couldn't find a cleaner option either without
> changing the generic KVM_PRE_FAULT_MEMORY path or breaking userspace
> setup ordering - as you noted, finalizing early can fail and would
> also block configuring ID regs, vGIC, PMU, or SVE after pre-faulting
> and before the first KVM_RUN.

On the other hand, we have a unique opportunity to avoid the papering
over the issue:

- pre-faulting is brand new, and we can still break in as much as we
  want (we can even take as long as we want to fix it if I disable it
  upstream right now)

- injecting an event is not something that makes sense much sense
  without having the state configured. Even if an SError can be
  injected in the non-NV case, an SEA absolutely depends on having
  VBAR and such configured.

Given that, pre-faulting and event injection before having defined the
state is pretty stupid. So I'd really like to explore what it takes to
get these two suckers to do an early init rather than making
everything else even more fragile.

Thanks,

	M.

-- 
Without deviation from the norm, progress is not possible.
