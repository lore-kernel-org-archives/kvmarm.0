Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796333731;
	b=ck6Ewe76l34t6rll2oRrAGbtveP3JPNovbi3LmRHcyITGusTXFHsHtZyvNUp1+nDaCnr
	 fB0c98erXmOXC8bzY4eRx8nXnqp1esCO5ALEl+I3aFXWWCCRsAFxm+b692KnA+yfGMj/q
	 oWV7hT7S5WHA15fDHh/ja6raag7PJ0eVCRj/oCVkDXY1FKcZ+qjL4azEurc8xp38ILyfJ
	 JjFqnEHhvUoqJP3Getb3FCPP6EtqWgxWjcWadJb+DSG4YIIzW32xlOtaQBYzSyndZzWYn
	 Wlol0PnCYQBA7mOC18njiJ0jlLjTOjOa4Eiw3QsuPt0TnBdbzBdvcKHDpFYJAyOxYPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796333731;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=1GdFaybE+mWJztt5kk0enGfYjPq1bIJhi+tGxKUstzU=;
	b=hNl13UFfMzh1BPUTILCYDeRgVtUPFJuEHAaRp9s8XLMb6/Ni9FwsUGwE3hnVOOpFAcQd
	 jN4tsbi4bA3QQnSdOf5HBezDh1YxPa2y3WDJzdiatZ+lWHBB6vnSzZMCH4nAvxkQ0sZHC
	 bFVZyvT7jGBd1RIMLwbJuSg6lQI6RWMIBeSnn6ZaJeo4F4fvg0GTI3eFfeE0hN2SMczLU
	 eEF6EAU6WU6KgijGLtWJSTL+v6V+ezhLCg8NKAuL4oXzwMw3cJt+R4II/12bNxpFZftHl
	 uqg063rb5z7g4Q2ln+vRZlzSxvR0Q/RcGalYvBu9pyVZ8UuAnLC4HCSIjbKDXqtivgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NIhoF39W;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5465606A330
	for <kvmarm@lists.linux.dev>; Thu,  3 Dec 2026 21:35:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5465606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NIhoF39W
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-863475627f7so416939a34.0
        for <kvmarm@lists.linux.dev>; Thu, 03 Dec 2026 13:35:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796333730; x=1796938530; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1GdFaybE+mWJztt5kk0enGfYjPq1bIJhi+tGxKUstzU=;
        b=NIhoF39Wx1psRH9aqFGDfohTjHVoAOx/pHBlaHNPA6aPLAK2a8n7aRGbShk5MYSPL1
         Y69dpeuqjR+Y+yyLzVcIPyDp6BH9xXIoGdPqXdC0FIGanS7ZS7F2rnZC4Q+r3JLW1C25
         NRu/bDoYtT964F6/V3yQZnJBgiIs3vb7oF6NMo8xOoOjDM4iGuJwKJfqyzgPXvhjADYO
         IVlCl5D0P5jlMTmQ6faJ7VtXDwsay8YG5NHeeFsFyrQAial0de8yPkMySBJS5QqErExR
         /vIXA4mdMeKm31nhw2lqkbaOIV8WP/Jry3Z5xrwWDCirGVkyZSNFdSVyGuZfUiFzgbRf
         aumQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796333730; x=1796938530;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1GdFaybE+mWJztt5kk0enGfYjPq1bIJhi+tGxKUstzU=;
        b=O5eW8fsvpaZtxaTH92yBdNKEc7CV1nR7TpPyJBk0ZrST1RmwCO+qxVf2zOzrT4ciIW
         5uAKW9ddVUlsnSoU3oFcwWonWv0kQKOR6SaJLZTD7BGFkPKQv2BM1IFqHydtcxhh/rp2
         XVwPYakJ1qXH6lRWo1e3CEDdO+rOcvT+4WJCeHkcNrMhDCIlWzCuKVyIRbZvGC/hYV6G
         Wj6B4dV7IBiXL4XMlUytu41o4bcGyRIidSWFHlZKmPdH0JaNr612UxJzlZrNXwVsCWCU
         a1RvX8AMQcXtoTv+l0h+ZpWV4TDJ3+4e18Fc+zsYEPi/x79yK97IGBEtAZTUvG6UAwnc
         5y0w==
X-Forwarded-Encrypted: i=1; AL+hErHdtiIDIe2lp4QLet20kewUPuymwNatcnZ1wGOfcrBclfSVJUESv2uW+89cbuOYHzEUEYSPYLU=@lists.linux.dev
X-Gm-Message-State: APuU4Z9R5JdLivfDq0kEFq8FaouTBCSPwF2e7BsHGhwCq4dN7jivKYyJ
	U6GuC8CYqJLur1cmIGItpjdmMuet8q1tnTR8lJjq1G4LhRd6wuvLyY7jJj2vy4ut1O3t4OdchHy
	q6gdcmZiOT6ai2PsrCANcfVjXRQ==
X-Received: from iobcg20.prod.google.com ([2002:a05:6602:2554:b0:9ea:224b:fb62])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:c44b:10b0:71a:f900:5348 with SMTP id 006d021491bc7-71b394816ddmr25826974eaf.32.1796333729661;
 Thu, 03 Dec 2026 13:35:29 -0800 (PST)
Date: Thu,  3 Dec 2026 21:35:29 +0000
In-Reply-To: <aw-VeT2KvcuBsjHG@kernel.org>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261119185215.632334-1-coltonlewis@google.com>
 <20261119185215.632334-17-coltonlewis@google.com> <aw-VeT2KvcuBsjHG@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203213529.2655236-1-coltonlewis@google.com>
Subject: Re: [PATCH v10 16/33] KVM: arm64: Set up MDCR_EL2 to handle a
 Partitioned PMU
From: Colton Lewis <coltonlewis@google.com>
To: Oliver Upton <oupton@kernel.org>
Cc: Colton Lewis <coltonlewis@google.com>, Marc Zyngier <maz@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Jonathan Corbet <corbet@lwn.net>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Oliver Upton <oupton@kernel.org> writes:

> On Thu, Nov 19, 2026 at 06:51:58PM +0000, Colton Lewis wrote:
>> +		if (cpumask_test_cpu(smp_processor_id(),
>> +				     vcpu->kvm->arch.supported_cpus) &&
>> +		    nr_guest_cntr < nr_host_cntr &&
>> +		    (cpus_have_final_cap(ARM64_HAS_HPMN0) || nr_guest_cntr > 0)) {
>
> nr_pmu_counters <= *host_data_ptr(nr_event_counters) should be a
> precondition of running on a supported CPU... IOW, the number of guest
> counters must already be supported by the selected PMU implementation.

Ack, KVM_ARM_VCPU_PMU_V3_ENABLE_PARTITION and kvm_arm_pmu_v3_init()
already enforce that guest HPMN is strictly less than nr_event_counters
on supported_cpus, so I'll turn that into a KVM_BUG_ON() in v11 instead
of silently falling back.

>> +			u64 hpmn = FIELD_GET(MDCR_EL2_HPMN, read_sysreg(mdcr_el2));
>> +			bool hpme;
>> +
>> +			if (hpmn < nr_host_cntr)
>> +				hpme = !!(read_sysreg(mdcr_el2) & MDCR_EL2_HPME);
>> +			else
>> +				hpme = !!(read_sysreg(pmcr_el0) & ARMV8_PMU_PMCR_E);
>
> This bit is extremely confusing. MDCR_EL2.HPME needs to always follow
> the host enable/disable of the PMU. We already have the PMU driver
> publish information into KVM for percpu state, this might be another
> example of where that makes sense.
>
> It shouldn't ever be the case that on vcpu_load() the canonical bit for
> the host PMU is MDCR_EL2.HPME.

Agreed.

>> +			mdcr |= (MDCR_EL2_HPMD | MDCR_EL2_HCCD);
>> +			if (is_pmuv3p5(read_pmuver()))
>
> read_pmuver() reads the ID register for every invocation which will be a
> trap to the L0 hypervisor every time under nested. If you need this sort
> of percpu state, set it up in kvm_init_host_debug_data().

Good catch. kvm_init_host_debug_data() already extracts pmuver from
ID_AA64DFR0_EL1, so I'll record a host_data flag there.

>> +	if (is_nested_ctxt(vcpu)) {
>>  		*mdcr |= (guest_mdcr & NV_MDCR_GUEST_INCLUDE);
>> +		if (kvm_pmu_is_partitioned(vcpu->kvm) &&
>> +		    kvm_pmu_hyp_counter_mask(vcpu))
>> +			*mdcr |= MDCR_EL2_TPM | MDCR_EL2_TPMCR;
>
> This could use a comment, because there's a rather load bearing detail
> here: you're emulating the effects of HPMN because the architecture
> doesn't nest.

Will add a comment in v11.

>> +		if (kvm_pmu_is_partitioned(vcpu->kvm) &&
>> +		    (__vcpu_sys_reg(vcpu, PMUSERENR_EL0) &
>> +		     ARMV8_PMU_USERENR_MASK)) {
>> +			*mdcr |= guest_mdcr & (MDCR_EL2_TPM | MDCR_EL2_TPMCR);
>> +			if (kvm_pmu_hyp_counter_mask(vcpu))
>> +				*mdcr |= MDCR_EL2_TPM | MDCR_EL2_TPMCR;
>
> Why do we need to do this in a hyp context?

is_hyp_ctxt() covers L1's userspace (EL0 with HCR_EL2.TGE=1) as well as
vEL2, and L1 can switch between them without re-running
kvm_arm_setup_mdcr_el2() (via kvm_hyp_handle_eret() or FEAT_NV3 on ERET,
and natively on SVC).

MDCR_EL2.{TPM,TPMCR,HPMN} still apply to L1's userspace
(BEHAVE_FORWARD_IN_HOST_EL0). Emulated PMU leaves physical TPM and TPMCR
set unconditionally, while Partitioned PMU clears them on FEAT_FGT. If
L1 leaves PMUSERENR_EL0 zero, hardware traps EL0 PMU accesses directly
to L1 vEL2 so physical TPM/TPMCR can stay clear. Once L1 enables EL0
access in PMUSERENR_EL0, L0 needs to re-enable physical TPM/TPMCR when
L1 sets virtual TPM/TPMCR or sub-partitions HPMN, otherwise L1's
userspace would bypass L1's traps and access counters >= L1's HPMN
directly.

I'll add a comment explaining this.
