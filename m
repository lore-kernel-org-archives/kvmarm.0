Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268727;
	b=zkgXey99v/mzGSRZzvWkCO0/g2CGoQtZgd19j6OV5qiCT8QJ/5W8/dckbsfKL0OsadCd
	 nhrr1VASDbcvYTmPlx23R8+sDTZRR+U7yKF/tx4mIndty3YIJxWa6hsSGiMavtFU4plem
	 Hc/VYPFP6+8q1HZ727uqNDHCnhKoLUCLmRPiHWWaAj6xzHv0JWfct8Q8F4ymaRxBwX2d3
	 AyhZV40ANfj4q5VY7wZBPRd1NPwpHUrgHSaTO4uH+PbWXNFEicO6BDmWOPCCyLVwdm6ug
	 rsmfP8jPwAnxmlpwp6PEmhkMp3XcZtjVt2IDCdR1YsZoA/ry6NeynV3G9XpiFFiKlrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268727;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jDJZaSMe1Qlw4kH+hYC7sInqDe1TyscOTnpsvdSyvr0=;
	b=2QMsZsDsUoqyC1juHNj5L+mmYoR7oE/IP/FZpqc05xywybUuMPSOKRvJlgIeCdpi8BAi
	 cB41Ft75zR4ZYA2uTMD4SeRn9r+EdgMnZrpfpoudJemi5z85cGmu0kppZsUJJ1qmIjRvE
	 MvrjbGlmg/NHz3oc2cqXjp8uf7tG4FSVgclgJaxkzjesg2++B0kpBJdUfxX27ypstr5l6
	 hWN7InHyRMATkTbObkkMHWWiGN+2y1tgIhHt6BRKK11PEKpA2IkDAp5VLxJCg/hyrLFxb
	 mVX1ZkE59JqMOMp0C2wIUeO/qgZL4E+8XkxRJLAEHQAnnFDBZokIYYmGRKgVWOT1yZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N2DIDBFg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFBF6606A31D;
	Mon, 14 Dec 2026 17:18:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N2DIDBFg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77E221F0156B;
	Mon, 14 Dec 2026 17:18:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797268726;
	bh=jDJZaSMe1Qlw4kH+hYC7sInqDe1TyscOTnpsvdSyvr0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=N2DIDBFg13PwcFdqmbsw2FnyuYEZVXaTwauyqII8cMhOpWPX3hmf1ltyiNkZelEIA
	 xRa/IUIKd1OJjyHFO2/hVjOZIsYUgQnmdJbCW8ZetN7r67bu1NOhDWggSE11fV2ejk
	 AkWRp9NCUBE6mogHA7Bs6QF4xVRYdWCmeNw37K700ZsXAoBXIlgOsPOnEBQXETl7GX
	 KncRZFTI3m9FSzAzvcobYkaExckW+oq9eiXF0TfJoJ8m61WNs7wxKWL+QFBFysj0pu
	 Q6lKCg3LkXhs/WkP8rAtZ70lg698LAMOA3I22+MkmcUsgkuLSAnrg018mbqhQZRTEK
	 M1YNAfFDAxaIg==
Date: Mon, 14 Dec 2026 17:18:38 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Marc Zyngier <maz@kernel.org>
Cc: Justin He <Justin.He@arm.com>, Wei Lin Chang <WeiLin.Chang@arm.com>, 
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
Message-ID: <ayAki9ona6DT51Wi@gremlin>
References: <20261206031105.497206-1-justin.he@arm.com>
 <20261206031105.497206-2-justin.he@arm.com>
 <oqqh3xwyszpkern4hrpvrl6ydcl2c7sncito4p3c27smv5wvis@547m3aowjrbi>
 <AS2PR08MB97865C5B146B6474A85C7CD4F7572@AS2PR08MB9786.eurprd08.prod.outlook.com>
 <86jyllwlgf.wl-maz@kernel.org>
 <AS2PR08MB97864AE538CB541EA839D458F7572@AS2PR08MB9786.eurprd08.prod.outlook.com>
 <ayAYgHuVsXnyriMG@gremlin>
 <86ik0vvlln.wl-maz@kernel.org>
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
In-Reply-To: <86ik0vvlln.wl-maz@kernel.org>

On Mon, Dec 14, 2026 at 05:05:40PM +0000, Marc Zyngier wrote:
> On Mon, 14 Dec 2026 16:41:30 +0000,
> "Lorenzo Stoakes (ARM)" <ljs@kernel.org> wrote:
> >
> > On Mon, Dec 07, 2026 at 09:57:35AM +0000, Justin He wrote:
> > >
> > >
> > > > -----Original Message-----
> > > [...]
> > > > > I agree, the split between kvm_running_vcpu and __hyp_running_vcpu on
> > > > > VHE isn't graceful. I couldn't find a cleaner option either without
> > > > > changing the generic KVM_PRE_FAULT_MEMORY path or breaking userspace
> > > > > setup ordering - as you noted, finalizing early can fail and would
> > > > > also block configuring ID regs, vGIC, PMU, or SVE after pre-faulting
> > > > > and before the first KVM_RUN.
> > > >
> > > > On the other hand, we have a unique opportunity to avoid the papering
> > > > over the issue:
> > > >
> > > > - pre-faulting is brand new, and we can still break in as much as we
> > > >   want (we can even take as long as we want to fix it if I disable it
> > > >   upstream right now)
> > > >
> > > > - injecting an event is not something that makes sense much sense
> > > >   without having the state configured. Even if an SError can be
> > > >   injected in the non-NV case, an SEA absolutely depends on having
> > > >   VBAR and such configured.
> > > >
> > > > Given that, pre-faulting and event injection before having defined the
> > > > state is pretty stupid. So I'd really like to explore what it takes to
> > > > get these two suckers to do an early init rather than making
> > > > everything else even more fragile.
> > > >
> > > Agreed. Performing the one-time initialization before vcpu_load() in both
> > > ioctls avoids partial loading altogether. It also ensures that
> > > KVM_SET_VCPU_EVENTS evaluates exception routing against properly
> > > initialized state.
> >
> > OK so I see that this is something of a mess then, right now, ugh. Thanks
> > for looking into this.
>
> [...]
>
> You're late to that party. See [1], which is merged and on its way to
> Paolo.

Oops! This cycle has my inbox even more of a disaster than usual :)

I'll go take a look to familiarise myself, at least...

--
Cheers, Lorenzo
