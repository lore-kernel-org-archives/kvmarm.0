Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587043;
	b=paqQWNz3o8E7AVgSp9z/Qp84Y6Ooegx00SFkiHnMz3kdE0b70jPWYzujMPt1APX0k5wl
	 KCbQ4OxOcBqPruUax9lMJs+2jiUzy3n2uywtzHzG3/aBuFBeskaa7WodmMAbClA/SAYXR
	 mHA/wvhwG6thvygCynw0Y/oBIbhc/AdahkO6bwk/t+zqTcFt5nxjw8w/0bQS8Vc1YjJV3
	 7VVRWs9mIQLjZ+uDkJTKwrihy+/rwH3VwYpyYQqzrRzesgWDjHco3zJuswULf3+bMfAtM
	 ikzpTBFhuGIO61OCA64tD4u7MrsaQJYvTb954YtNJxeM4r4/cVfKisvZAU2dQZ/Lhpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587043;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=U45SfACWYE3KR7YV2MiKZRJz87GorHOP6x38DVJApiA=;
	b=tM/35G1TS45Mevll/a2xAtTBgSJDAlJc0VLFcAoq1SPKcoeX7ysysGR5sb9QnTt2OdWm
	 8w1fsgjtVoLMVTWplXVBHMUldSCF5eIgMpMLFtTIkNnbjuBCUkmZVcDyHmwrjkqhm8lcp
	 BZ5D1jg+gb3E0uQgwkF17GazGeTcN4EKHxkdJqRSiJfKeciKO58ofN1+jk4Uw6CeXUNDx
	 kEfONaYt+Ik+GSy08dYezwZm1vAbgUNe1MVgEny4RjB4AzJTHsB1KN7yS+lvqKJ5kSabr
	 /julEkGo94SQ4w2NvDhcVfOZxMmxcZeiNt6WhL0q2WCMMGhAO+ESYIK9NQXTk4iI71Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YsjcV0wS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 804E0606A331;
	Fri, 18 Dec 2026 09:44:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YsjcV0wS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55CE11F000D9;
	Fri, 18 Dec 2026 09:44:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797587043;
	bh=U45SfACWYE3KR7YV2MiKZRJz87GorHOP6x38DVJApiA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YsjcV0wSGWtHcLg8rHEuKF3ZJP0ATqBpuXdHS+MJh186y+bvi2aPFF2zl/LmnShls
	 jhFu9163pQ2DnawlwjeGIWuPn/yaFGRym1ImnGUaCyqiGiZkUX4iScji69y13xk7Za
	 U6cu4a0v/RQE4jIWp7BD1lAmiQEhs1cTvQkRoFs9p2pws7uuq9TxRS3q8fN1XS4qs0
	 jJ8zXXrVoBafwRgdZPw4lEvwL/7cqy6IAt4N5arpUvnQyL2BP9XQHhUX3GgrPwxUEc
	 vVOK7kngSwQhldEKRW6HGFW8R3k35NIly6shnCAqy+R1dLMHsh3r90bhLRoSB3tubS
	 5DRpjxumd+BXw==
Date: Fri, 18 Dec 2026 01:44:02 -0800
From: Oliver Upton <oupton@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, Marc Zyngier <maz@kernel.org>
Subject: Re: [PATCH 10/11] KVM: arm64: nv: Invalidate perf events on nested
 transitions
Message-ID: <ayUAYoT8xxByOyQQ@kernel.org>
References: <20261218084411.1798759-1-oupton@kernel.org>
 <20261218084411.1798759-11-oupton@kernel.org>
 <sashiko-outbox-277091@kernel.org>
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
In-Reply-To: <sashiko-outbox-277091@kernel.org>

On Fri, Dec 18, 2026 at 09:05:35AM +0000, sashiko-bot@kernel.org wrote:
> > @@ -1400,13 +1398,11 @@ void kvm_pmu_nested_transition(struct kvm_vcpu *vcpu)
> >  		 * different at EL1 vs. EL2, as we're multiplexing the true EL1
> >  		 * event filter bit for nested.
> >  		 */
> > -		if (kvm_pmc_counts_at_el1(pmc) == kvm_pmc_counts_at_el2(pmc))
> > -			continue;
> > -
> > -		kvm_pmu_create_perf_event(pmc);
> > -		reprogrammed = true;
> > +		if (!pmc->perf_event ||
> > +		    kvm_pmc_counts_at_el1(pmc) == kvm_pmc_counts_at_el2(pmc))
> > +			__clear_bit(i, &mask);
> >  	}
> >  
> > -	if (reprogrammed)
> > -		kvm_vcpu_pmu_restore_guest(vcpu);
> > +	if (mask)
> > +		kvm_pmu_invalidate_event_mask(vcpu, mask);
> >  }
> 
> [Severity: Medium]
> Does calling kvm_pmu_invalidate_event_mask() here regress nested
> transition overhead by reloading every implemented PMU counter?
> 
> kvm_pmu_invalidate_event_mask() stops the counters in mask and posts
> KVM_REQ_RELOAD_PMU, discarding mask.  On guest re-entry,
> kvm_vcpu_reload_pmu() passes kvm_pmu_implemented_counter_mask(vcpu) to
> kvm_pmu_reprogram_counter_mask().
> 
> Every unaffected counter with an attached perf_event then goes through
> perf_event_enable() or perf_event_disable(), taking ctx->mutex and
> ctx->lock even when already in the target state.  Any enabled counter
> with a NULL perf_event also retries kvm_pmu_create_perf_event().

Sure, we could avoid locks if the state of the perf event already
matches the state of the PMC. But that's not an issue specific to this
change.

> [Severity: Low]
> Can posting KVM_REQ_RELOAD_PMU here cause an extra aborted guest-entry
> pass when injecting a nested hypervisor IRQ?
> 
> When KVM_REQ_GUEST_HYP_IRQ_PENDING triggers kvm_inject_nested_irq() ->
> kvm_inject_nested() -> kvm_pmu_nested_transition(), check_vcpu_requests()
> has already checked KVM_REQ_RELOAD_PMU:
> 
> arch/arm64/kvm/arm.c:check_vcpu_requests() {
> 	...
> 		if (kvm_check_request(KVM_REQ_RELOAD_PMU, vcpu))
> 			kvm_vcpu_reload_pmu(vcpu);
> 	...
> 		check_nested_vcpu_requests(vcpu);
> }
> 
> The pending KVM_REQ_RELOAD_PMU then makes kvm_vcpu_exit_request() abort
> guest entry in kvm_arch_vcpu_ioctl_run() after disabling preemption and
> IRQs and flushing hwstate, forcing the pre-entry loop to run twice.
> Moving check_nested_vcpu_requests() before KVM_REQ_RELOAD_PMU would
> avoid the extra pass.

Again, this is micro-optimizing something that just plain hurts.

Thanks,
Oliver
