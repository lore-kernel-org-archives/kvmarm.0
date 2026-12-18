Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586715;
	b=1k4Qr2WkcBmxWTcBg3qsCjWAzKABu/DksVuaUI+2gm23xzwmgM30F4jaj8fgGv71DxrC
	 UjvNvZ2u57DZYY4GvorTmxYWdPQPBhwABSnM8WmCN4KMe5V+e3KjCeVJxQpizMOGTi1Ty
	 DgKGYs+Wli9a18F7+/a/d+y2w3UkZpiLjocw0NUQYyHqwZL+TphDWlzVfaa5dFjkpc2EK
	 wEnWxzZ36RsyfB2MX3M2ABkuAVG0Qd+qwAZ0jNMF+h0YRyVPbzjunAon5wKHzR7pe2Luz
	 NiVhqo9WwJJo0Wg+cSVP0JzygEqu07wz7IhKaa1O2RsRawzl8YeHA8snCw9qWAY7thg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586715;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=vkLmbyzGrf3zEvSPtnrm4J+lHrCs259MVfNHiCDJSxI=;
	b=GdlUmpWU4AUI5tZKrMR6lxLgaR2dy2SryttcMWqct5TwMdjbjQkY+45bFWOX4jGDkmRE
	 WhJ2esLqEi4rbS8/RNWpQ2drHmu7W4GJIaUDoM9mWAN3JN5BtVvGFUAQIQ+94QaWaK22w
	 RmDUOTSM3KkaPgWz2atuAv+tptQg5iRIkjIIfA2WgfHOpxbAR6P9796ujXhyYcc6u6wNj
	 nMrKzLC3Xro0dTWXh3o8O+mcafBXGcEuLaXzxzbKVYe/NLD8FK65AAYWPTQfhUAUocsZf
	 P2AO6PGza39yWvYZzb/wOXHsH8wUigQS120oY20Br6UX9cHYNQbzzutIAzeeQgDcrRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E+gEMf0m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0F95606A32D;
	Fri, 18 Dec 2026 09:38:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E+gEMf0m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 111B31F000D9;
	Fri, 18 Dec 2026 09:38:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797586715;
	bh=vkLmbyzGrf3zEvSPtnrm4J+lHrCs259MVfNHiCDJSxI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=E+gEMf0mYZKYNUFJlc69XsJXQTfZTkBMuKkx1aNqh2lnXTYo6F6G3WItMAOVDdvQB
	 2IhCdfG2nzWcnclmiI0NHaYeVlLpn2EbZVzuBi7vA8opZkSrkCIAQDp/t2WqzWF+j0
	 Ttv4dU+j5G5LgYxo1j1TH8NNG20ja9mTN1fTbQgeGJujbxDxaDMIihYnzgKGe+Tp5p
	 iCCbMfn8eQXXHr5qIf8y9L1N10p9KxH65IQS57+x+wikUdSV18MmDDXL6XhmCMsuhM
	 oQynlM65jtL/Bkm3lyEin/GlgeoAn7YcA2ZkXO4Jgs+CdziPFzjyJ2jqzY0TcGL6dT
	 7qKOClLbSmecg==
Date: Fri, 18 Dec 2026 01:38:33 -0800
From: Oliver Upton <oupton@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, Marc Zyngier <maz@kernel.org>
Subject: Re: [PATCH 09/11] KVM: arm64: nv: Invalidate perf events for PMU
 fields in MDCR_EL2
Message-ID: <ayT_GfdJCZee5J-D@kernel.org>
References: <20261218084411.1798759-1-oupton@kernel.org>
 <20261218084411.1798759-10-oupton@kernel.org>
 <sashiko-outbox-277098@kernel.org>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-277098@kernel.org>

On Fri, Dec 18, 2026 at 09:07:11AM +0000, sashiko-bot@kernel.org wrote:
> > +	/*
> > +	 * Everything else changes the context of the counters and requires
> > +	 * reprogramming the backing perf events.
> > +	 */
> > +	mask = MDCR_EL2_HPMN | MDCR_EL2_HLP | MDCR_EL2_HPMD | MDCR_EL2_HCCD;
> > +	if ((old ^ val) & mask)
> > +		kvm_pmu_invalidate_event_mask(vcpu, kvm_pmu_implemented_counter_mask(vcpu));
> 
> [Severity: Medium]
> Can access_mdcr() narrow the counter mask passed to
> kvm_pmu_invalidate_event_mask() per changed field, as kvm_pmu_handle_pmcr()
> does?
> 
> Passing kvm_pmu_implemented_counter_mask(vcpu) tears down and recreates the
> backing perf_event for every implemented counter on any change to HPMN, HLP,
> HPMD, or HCCD.  For a nested hypervisor toggling HCCD or HPMD across L1/L2
> transitions, this adds unnecessary perf_event teardown on MDCR_EL2 traps.

That's entirely intentional. Emulating the PMU on nested sucks and
there's no point in optimizing it further. So in that case I'm going to
choose the "obviously correct" approach.

Thanks,
Oliver

> Each field only affects a subset of counters: HCCD only affects the cycle
> counter, HLP only affects kvm_pmu_hyp_counter_mask(vcpu) (which is empty
> when HPMN equals nr_pmu_counters), HPMD excludes hyp-reserved counters, and
> HPMN only changes membership between the old and new hyp masks.
> 
> Computing the union of affected counter masks and skipping invalidation when
> the mask is zero avoids reprogramming unaffected counters.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261218084411.1798759-1-oupton@kernel.org?part=9
