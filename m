Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267943;
	b=FRq3BPkOWaqUMcEq4SI+o8bMBY1zRr+W+Bll6L6jpNWPXp1OSwt03nOqjYnpm2o8uQR6
	 ssi1ZMMa/7uBozTSJIDgOXY8J4eVpDK8YPicRooriJxye7sXdYO3HtxHFP11ONQ1nHJwD
	 M23t2ZfpMHxTB4J1FRd3Wt2qJA9ImC4YJJlHNNGWzlK4qX5A49eXzjRkukFXN4fZEkEY1
	 d+D4lBFwqAyNtZJNFouBgna1S5KmBwvkbio0lznVkpCpR+E3GGjpCasP5LBrkPdm8K9Xf
	 dtH6L1k/ORikNKENXlSontQK0ztLxeVL+ktOrV5+KDaKs112laGQv6oQJxZjL984bEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267943;
	h=Received:DKIM-Signature:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-SA-Exim-Connect-IP:X-SA-Exim-Rcpt-To:X-SA-Exim-Mail-From:
	 X-SA-Exim-Scanned;
	bh=mqUgTaUHE0FsdHQIuNwD1Rtr0uKT3xUReovt5qEB44E=;
	b=42jHk6/b3xAG21BgzB4xQUIi0Ly3vTLTaLeWPB6JvlWlphOO8AYVAOgA8axoCklexUIS
	 gpyvAl2Jjm8sZYCAoe7WQKt7RM8ZVg9KdgjLRr0JWQ7BJsEvzN6C4w+01bdVAoODy437i
	 5Ky5tBLnTextnuaZC9gKZhvIRGvgMa1RWpJuP10Ch5XC4AkuWneIU+xfSVaDPBD75tDPi
	 wsWEuSTRFEDCKcUxgJGSZW5vO3ya60CUljk/+G7E9hC8Ydu4IpH8gF/vT3Yyy7XGd8GrC
	 +mN5ntyWWVdnuzWasKneCi90R8aUU6tLMtAGEvP2IXlc5uudRAbwKqGOpjeWdqt2rtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E2YlCRrI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA30606A31D;
	Mon, 14 Dec 2026 17:05:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E2YlCRrI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74D631F00936;
	Mon, 14 Dec 2026 17:05:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267943;
	bh=mqUgTaUHE0FsdHQIuNwD1Rtr0uKT3xUReovt5qEB44E=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=E2YlCRrIUX4agrm+LpayD36PrJmxucWIeVbSI+b66/qASm5vuvqO5/lXf2qFgIpM8
	 wngn7nwRb6ietyidRvCkwsDxkCEsCVKb8SBgrjlQB6JL32ietDToSZJc+eOqZAl8PX
	 Rgr/46BmaJpn1zXBRfDgrmYijPgaoSygxjn3TloxX9D0kX7kUyhp7VRLM33yXXZ4tu
	 /uE7ROT5HBKQZAWMO6m4/VsgEX5BbiCDGOKKJSl+ZgGTjTIrt/LpCe05dcMU3AmwY8
	 Z7NmXhHsmDL4oh8FWJi0k5Ro777z8G/zVi8APThTXhcrONqlT9RqPZ2kYsOn0TNnRS
	 SBIqZbx5Z8wsw==
Received: from sofa.misterjones.org ([185.219.108.64] helo=goblin-girl.misterjones.org)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xd9Ua-0000000BJ9K-48CL;
	Mon, 14 Dec 2026 17:05:41 +0000
Date: Mon, 14 Dec 2026 17:05:40 +0000
Message-ID: <86ik0vvlln.wl-maz@kernel.org>
From: Marc Zyngier <maz@kernel.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Justin He <Justin.He@arm.com>,
	Wei Lin Chang <WeiLin.Chang@arm.com>,
	Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	nd <nd@arm.com>,
	Joey Gouly <Joey.Gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki Poulose <Suzuki.Poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <Catalin.Marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <Mark.Rutland@arm.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Sascha Bischoff <Sascha.Bischoff@arm.com>,
	Dan Carpenter <dan@pereq.eu>,
	Yao Yuan <yaoyuan@linux.alibaba.com>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	"kvmarm@lists.linux.dev" <kvmarm@lists.linux.dev>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"linux-kselftest@vger.kernel.org" <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH v3 1/2] KVM: arm64: Don't load hardware vCPU state before first run
In-Reply-To: <ayAYgHuVsXnyriMG@gremlin>
References: <20261206031105.497206-1-justin.he@arm.com>
	<20261206031105.497206-2-justin.he@arm.com>
	<oqqh3xwyszpkern4hrpvrl6ydcl2c7sncito4p3c27smv5wvis@547m3aowjrbi>
	<AS2PR08MB97865C5B146B6474A85C7CD4F7572@AS2PR08MB9786.eurprd08.prod.outlook.com>
	<86jyllwlgf.wl-maz@kernel.org>
	<AS2PR08MB97864AE538CB541EA839D458F7572@AS2PR08MB9786.eurprd08.prod.outlook.com>
	<ayAYgHuVsXnyriMG@gremlin>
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
X-SA-Exim-Rcpt-To: ljs@kernel.org, Justin.He@arm.com, WeiLin.Chang@arm.com, oupton@kernel.org, fuad.tabba@linux.dev, nd@arm.com, Joey.Gouly@arm.com, seiden@linux.ibm.com, Suzuki.Poulose@arm.com, yuzenghui@huawei.com, Catalin.Marinas@arm.com, will@kernel.org, Mark.Rutland@arm.com, pbonzini@redhat.com, seanjc@google.com, shuah@kernel.org, Sascha.Bischoff@arm.com, dan@pereq.eu, yaoyuan@linux.alibaba.com, linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, linux-kernel@vger.kernel.org, kvm@vger.kernel.org, linux-kselftest@vger.kernel.org
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false

On Mon, 14 Dec 2026 16:41:30 +0000,
"Lorenzo Stoakes (ARM)" <ljs@kernel.org> wrote:
> 
> On Mon, Dec 07, 2026 at 09:57:35AM +0000, Justin He wrote:
> >
> >
> > > -----Original Message-----
> > [...]
> > > > I agree, the split between kvm_running_vcpu and __hyp_running_vcpu on
> > > > VHE isn't graceful. I couldn't find a cleaner option either without
> > > > changing the generic KVM_PRE_FAULT_MEMORY path or breaking userspace
> > > > setup ordering - as you noted, finalizing early can fail and would
> > > > also block configuring ID regs, vGIC, PMU, or SVE after pre-faulting
> > > > and before the first KVM_RUN.
> > >
> > > On the other hand, we have a unique opportunity to avoid the papering
> > > over the issue:
> > >
> > > - pre-faulting is brand new, and we can still break in as much as we
> > >   want (we can even take as long as we want to fix it if I disable it
> > >   upstream right now)
> > >
> > > - injecting an event is not something that makes sense much sense
> > >   without having the state configured. Even if an SError can be
> > >   injected in the non-NV case, an SEA absolutely depends on having
> > >   VBAR and such configured.
> > >
> > > Given that, pre-faulting and event injection before having defined the
> > > state is pretty stupid. So I'd really like to explore what it takes to
> > > get these two suckers to do an early init rather than making
> > > everything else even more fragile.
> > >
> > Agreed. Performing the one-time initialization before vcpu_load() in both
> > ioctls avoids partial loading altogether. It also ensures that
> > KVM_SET_VCPU_EVENTS evaluates exception routing against properly
> > initialized state.
> 
> OK so I see that this is something of a mess then, right now, ugh. Thanks
> for looking into this.

[...]

You're late to that party. See [1], which is merged and on its way to
Paolo.

	M.

[1] https://lore.kernel.org/all/20261207142851.3709151-1-justin.he@arm.com/

-- 
Without deviation from the norm, progress is not possible.
