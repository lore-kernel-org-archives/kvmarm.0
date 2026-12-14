Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266498;
	b=1CnCOupjiG8N4OeML+yJXftOLdKUMyZQBMmXasz5BniAMQnvhiKDkwKJCrdis3ksyo1C
	 p+HCRpGD1twRCQFP6ebJsMAvwQttwTo0gnnKqyyx1ppPJwLkQmWQor/iG+X0eIX09jMUR
	 K8iTf6y9zNEw4B3ht43nTPEa/wD+Hf56C8rFwfRo63e3uKmIBGSS97XxgLtjuuJNmge+z
	 o0MWFR3dYgAidAXORA2xDnmM94fRkH7MbN35JmzTDuK8ClsOQhl4yIjlIMeQZdppFj7ZM
	 q1meUg443hKSJZQh5MC1mF8e1kSndh9jOetD5YZO4GPZ3f3N4y4BfwSVNEFocscr6vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266498;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JsGw0DTIRbXASDOPlFRzcxooE3qUeAtYedirewLrsVI=;
	b=QXrYK/0Iq5rpvzpS195g+jtt75hS8+4lu/zhC4ZYr4QKJkieFZBlXOCap/wZp25E68Iz
	 7nqdQbaoqM7E0wJQcyDTi7XthpT9e+wCQGuOcXIZcDGhd+C+KHAS4mGjiGcXsMxX96bjq
	 qXaFKZa52Ls9qoLzAu9XTRl87lmE4bbMftriebJE09WvNbHJmTbl6vCpqGd0RdJhYjIJ6
	 jX07JYhO66kjqaZcbRjW+JACqtUAaDyTUj8OBlojmjAxGzilFtM9q0PK2HLvhupntBo9z
	 9tKKS+VpaZJAd/CorK31miuIs4XyLVyvs+S0R07qiav4XuIeRtidWSuo273Z4TDaRqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dn0Am1dv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04005606A327;
	Mon, 14 Dec 2026 16:41:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dn0Am1dv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDD8D1F01564;
	Mon, 14 Dec 2026 16:41:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797266497;
	bh=JsGw0DTIRbXASDOPlFRzcxooE3qUeAtYedirewLrsVI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dn0Am1dvIJUy07J9QT65BN5YNgNR9McddOEG72Oq9/Xcxiq1lc9mDosvSuqonY5xH
	 7aQGUwTxvUnt0R45FHhcjbxFXk7xaLs/+ATLCYOOClLwC/jDJGP6nGAw8+Cohlte93
	 C+fGO/Gys8OsUQY5rxg3weWajmoDdr7TA+sp4cEAOzfNURK0FwTtuQuD4znx3C6Ipd
	 IykXjox+s+KUSMNMGK5dWsTspQhHoigIOABJe8cYHde5f5o8XmZfUjnOQVOaOGdR2/
	 ycfzVmo370nH/x+Ftz0dFxE42xqwnwRxPpYwTRwmKnjC5S6L9k7k10Vz66TJRNUFid
	 skd07YiSDKWcA==
Date: Mon, 14 Dec 2026 16:41:30 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Justin He <Justin.He@arm.com>
Cc: Marc Zyngier <maz@kernel.org>, Wei Lin Chang <WeiLin.Chang@arm.com>, 
	Oliver Upton <oupton@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>, nd <nd@arm.com>, 
	Joey Gouly <Joey.Gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki Poulose <Suzuki.Poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Catalin Marinas <Catalin.Marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <Mark.Rutland@arm.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, 
	Sascha Bischoff <Sascha.Bischoff@arm.com>, Dan Carpenter <dan@pereq.eu>, 
	Yao Yuan <yaoyuan@linux.alibaba.com>, 
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, "kvmarm@lists.linux.dev" <kvmarm@lists.linux.dev>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "kvm@vger.kernel.org" <kvm@vger.kernel.org>, 
	"linux-kselftest@vger.kernel.org" <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH v3 1/2] KVM: arm64: Don't load hardware vCPU state before
 first run
Message-ID: <ayAYgHuVsXnyriMG@gremlin>
References: <20261206031105.497206-1-justin.he@arm.com>
 <20261206031105.497206-2-justin.he@arm.com>
 <oqqh3xwyszpkern4hrpvrl6ydcl2c7sncito4p3c27smv5wvis@547m3aowjrbi>
 <AS2PR08MB97865C5B146B6474A85C7CD4F7572@AS2PR08MB9786.eurprd08.prod.outlook.com>
 <86jyllwlgf.wl-maz@kernel.org>
 <AS2PR08MB97864AE538CB541EA839D458F7572@AS2PR08MB9786.eurprd08.prod.outlook.com>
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
In-Reply-To: <AS2PR08MB97864AE538CB541EA839D458F7572@AS2PR08MB9786.eurprd08.prod.outlook.com>

On Mon, Dec 07, 2026 at 09:57:35AM +0000, Justin He wrote:
>
>
> > -----Original Message-----
> [...]
> > > I agree, the split between kvm_running_vcpu and __hyp_running_vcpu on
> > > VHE isn't graceful. I couldn't find a cleaner option either without
> > > changing the generic KVM_PRE_FAULT_MEMORY path or breaking userspace
> > > setup ordering - as you noted, finalizing early can fail and would
> > > also block configuring ID regs, vGIC, PMU, or SVE after pre-faulting
> > > and before the first KVM_RUN.
> >
> > On the other hand, we have a unique opportunity to avoid the papering
> > over the issue:
> >
> > - pre-faulting is brand new, and we can still break in as much as we
> >   want (we can even take as long as we want to fix it if I disable it
> >   upstream right now)
> >
> > - injecting an event is not something that makes sense much sense
> >   without having the state configured. Even if an SError can be
> >   injected in the non-NV case, an SEA absolutely depends on having
> >   VBAR and such configured.
> >
> > Given that, pre-faulting and event injection before having defined the
> > state is pretty stupid. So I'd really like to explore what it takes to
> > get these two suckers to do an early init rather than making
> > everything else even more fragile.
> >
> Agreed. Performing the one-time initialization before vcpu_load() in both
> ioctls avoids partial loading altogether. It also ensures that
> KVM_SET_VCPU_EVENTS evaluates exception routing against properly
> initialized state.

OK so I see that this is something of a mess then, right now, ugh. Thanks
for looking into this.

So kvm_arch_pre_fault_allowed() already checks kvm_vcpu_initialized() and
kvm_arch_vcpu_run_pid_change() (which establishes state that we need) runs
afterwards at first KVM_RUN.

I remember (I think, maybe :P) looking at this when working on the series -
the concern was that if we do perform the initialisation there on
pre-fault, that could be out of order for the user who maybe wants to setup
other stuff (register settings, etc.) _after_ a pre-fault.

OTOH - Marc, am I understanding you correctly that you think that'd be a
silly thing for the user to do anyway, so it makes sense to do this
regardless?

I think you'd definitely need to update the documentation to explain that's
what's happening (in the KVM_PRE_FAULT_MEMORY section of
Documentation/virt/kvm/api.rst).

I agree that injecting a fault _then_ wanting to change how the VM is
configured is a pretty braindead thing to try... :)

But for KVM_SET_VCPU_EVENTS, isn't doing something similar there quite
dangerous? VMMs are presumably running that whenever, and locking the
configuration at that point could therefore be problematic?

>
> I'll rework the series along these lines, separating the one-time
> initialization tracking from vcpu->pid, and send v4 after testing.

Thanks!

>
> ___
> Best Regards,
> Jia He (Justin)
>

--
Cheers, Lorenzo
