Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632257;
	b=PHK7L6itDE+gerue+JvAssaYx1RACd1tSjIUeURPDy9DV+60UQjoW+PABW3OCuMVPaV9
	 a4TOpx2zFu4yI0oln8Ty/Whx6MIyKlAkdLpxfHj29vbxaFpkGJgEztLW9ppllu1wMKplJ
	 BTJHQgafxDqsbznJaZO7MC9kcftkUw0TCPrvfQo4HqYZu4KEyR4mOgRnwRTPt7XIiWKVQ
	 ZVpY2WJz2jYzegY/U37XSjgoOXfTz2f9+bzb2I/CwtVPy7Y/J7VqB+L4bBWef2Fm+hJxq
	 5F454t56YaeE1BT1hNmv2Lpx8+H+ZJIQQymVccRrkON2YO/N58ohl1Jjvtvo2HOOxCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632257;
	h=Received:DKIM-Signature:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-SA-Exim-Connect-IP:X-SA-Exim-Rcpt-To:X-SA-Exim-Mail-From:
	 X-SA-Exim-Scanned;
	bh=nStotUHskU0N/W15DpOmNPF0zp5vPsf79KdKtlTyNbk=;
	b=Hl1ZGKYkbgLl5IGUSmoiFINLXf6syn1rvkwVJ+Das+hiQXrxnySrG7VkJ2KyT3ukeGLy
	 dAXUOH8RLhMx9GREhefkwHopuF07RG2b1CEWoVzwvd9p1VTnkVVY4lvwElCK7MEXFisXn
	 4nzPAJJtA+XH3cZ+Ts0kiXjaQocWreag71vyN3w5pY2vUYnzlnwZ8yw18OxhUbb5Auv4H
	 Jb3z8GN+1FaRWWFiGG/jYH9frA98jI07YnIKsZjMUrcWgfXDeuFp95FvL8je9gqHTQazp
	 gYjhc7MgvFgY2QTDDonWqyDslrqCA5pYoFRf7o3lMg24viDfLOFYScGMxRSo6IjP8PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VbHmnihR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B16A9606A31D;
	Mon,  7 Dec 2026 08:30:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VbHmnihR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 468101F00A07;
	Mon,  7 Dec 2026 08:30:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796632257;
	bh=nStotUHskU0N/W15DpOmNPF0zp5vPsf79KdKtlTyNbk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=VbHmnihRIH9rdec1ls0wy8P1axFnaamHdGyrk3FVOx//k1k0r8mb6ArlOHh6qB1Vx
	 kNbt2sdfPaC/IScH35Q+8yOFASU12gf8o4QLJjM4CcSbKDil8SHgiIJJrsMT+QJMH0
	 K5WMqgvkDfttSICnDLaXUl7dJkS6Xh6C92K4pVjxKY0zYPoVR1LZ7v5f8ocNnlHV3D
	 6xxcqY+HP/WIFg55MAA+C0/QbSDNRCPKiEMLmxZ323XNBs0Y+oY260M+3I198NI4J1
	 pMPMo0twUmI8JOS20L64XFYpe57kQTrJfw87lD2nk8HlOYzrlsN79zpaIap3W7vGgK
	 6ic6qqpAxNwYA==
Received: from sofa.misterjones.org ([185.219.108.64] helo=goblin-girl.misterjones.org)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xaU7a-000000081Tz-3KJp;
	Mon, 07 Dec 2026 08:30:54 +0000
Date: Mon, 07 Dec 2026 08:30:54 +0000
Message-ID: <86ik15wkzl.wl-maz@kernel.org>
From: Marc Zyngier <maz@kernel.org>
To: Steffen Eiden <seiden@linux.ibm.com>
Cc: Andreas Grapentin <gra@linux.ibm.com>,
	Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Janosch Frank <frankja@linux.ibm.com>,
	Claudio Imbrenda <imbrenda@linux.ibm.com>,
	David Hildenbrand <david@kernel.org>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Friedrich Welter <fritz@linux.ibm.com>,
	Gautam Gala <ggala@linux.ibm.com>,
	Hariharan Mari <hari55@linux.ibm.com>,
	Hendrik Brueckner <brueckner@linux.ibm.com>,
	Nico Boehr <nrb@linux.ibm.com>,
	Ulrich Weigand <Ulrich.Weigand@de.ibm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Paolo Bonzini <pbonzini@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-s390@vger.kernel.org
Subject: Re: [PATCH 01/12] arm64: Prepare for sharing with s390
In-Reply-To: <20261207081950.20120-A-seiden@linux.ibm.com>
References: <20261202-smccc-v1-0-48340e2737b6@linux.ibm.com>
	<20261202-smccc-v1-1-48340e2737b6@linux.ibm.com>
	<86y0a5wb3y.wl-maz@kernel.org>
	<axKh9IVloSuL1wbT@li-d8547bcc-2d90-11b2-a85c-a70f2a37009a.ibm.com>
	<87fqwbo9ts.wl-maz@kernel.org>
	<20261207081950.20120-A-seiden@linux.ibm.com>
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
X-SA-Exim-Rcpt-To: seiden@linux.ibm.com, gra@linux.ibm.com, oupton@kernel.org, fuad.tabba@linux.dev, joey.gouly@arm.com, suzuki.poulose@arm.com, yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, borntraeger@linux.ibm.com, frankja@linux.ibm.com, imbrenda@linux.ibm.com, david@kernel.org, hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com, svens@linux.ibm.com, fritz@linux.ibm.com, ggala@linux.ibm.com, hari55@linux.ibm.com, brueckner@linux.ibm.com, nrb@linux.ibm.com, Ulrich.Weigand@de.ibm.com, arnd@arndb.de, pbonzini@redhat.com, linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, linux-kernel@vger.kernel.org, kvm@vger.kernel.org, linux-s390@vger.kernel.org
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false

On Mon, 07 Dec 2026 08:19:50 +0000,
Steffen Eiden <seiden@linux.ibm.com> wrote:
> 
> On Sat, Dec 05, 2026 at 06:34:39PM +0000, Marc Zyngier wrote:
> > On Fri, 04 Dec 2026 11:27:55 +0000,
> > Andreas Grapentin <gra@linux.ibm.com> wrote:
> > > 
> > > On Dec 04 26, Marc Zyngier wrote:
> > > > On Wed, 02 Dec 2026 14:11:39 +0000,
> > > > Steffen Eiden <seiden@linux.ibm.com> wrote:
> > > > > 
> > > > > Add s390 guards for arm headers which reside in include/kvm. This allows
> > > > > s390 to use headers placed in its arch include/arm64/ .
> > > > 
> > > > As I said in my reply to another patch, this isn't an acceptable
> > > > outcome. If you are taking the full include file, you take it all,
> > > > without s390 stuff in it.
> > > > 
> > > > > diff --git a/include/kvm/arm_hypercalls.h b/include/kvm/arm_hypercalls.h
> > > > > index 2df152207ccd..5ce4c2d43f9a 100644
> > > > > --- a/include/kvm/arm_hypercalls.h
> > > > > +++ b/include/kvm/arm_hypercalls.h
> > > > > @@ -4,7 +4,10 @@
> > > > >  #ifndef __KVM_ARM_HYPERCALLS_H
> > > > >  #define __KVM_ARM_HYPERCALLS_H>
> > > > >
> > > > > +/* s390 provides its own header view */
> > > > > +#ifndef __s390__
> > > > >  #include <asm/kvm_emulate.h>
> > > > > +#endif // !__s390__
> > > > >
> > > > >  int kvm_smccc_call_handler(struct kvm_vcpu *vcpu);
> > > >  
> > > > The real question really is: why can't this directly target your own
> > > > version of kvm_emulate.h? My hunch is that the problem is in the
> > > > generated path:
> > > > 
> > > > $ find . -name kvm_emulate.h | grep arm64
> > > > ./arch/s390/include/arm64/kvm_emulate.h
> > > > ./arch/arm64/include/asm/kvm_emulate.h
> > > > 
> > > > Shouldn't the s390 path be arch/s390/include/arm64/asm/kvm_emulate.h
> > > > so that <asm/kvm_emulate.h> reaches the correct file?
> > > 
> > > We tried this initially, but there were examples where a header with the
> > > path ./arch/s390/include/asm/foo.h already exists, which would shadow
> > > the generated header during compile time.
> > > 
> > > We tried to solve this with a bunch of unholy trickery in the include
> > > paths, but in the end we settled for rewriting all the asm/ includes to
> > > arm64/ during processing of the shared headers to separate the
> > > namespaces cleanly.
> > > 
> > > The fallout of this decision is that actually verbatim shared headers
> > > now disagree in their view of the include path.
> > 
> > There seem to be a pretty simple solution to this conundrum, in the
> > form of a symbolic link. See the hack below, which allows me to build
> > the kvms390/sea branch without any __s390__ horror.
> >
> 
> Yes I thought about symlinking as well but on a per file base but this
> gerneral approach should also work. At least it is better than poisinig
> arm code with __s390__. I agree with that. If-defing at this position is
> more like a hack.
> 
> I'll evaluate this approach and add your patch to the series if
> feasible.

Thanks. If you do, can you please fix the commit message as below?

> 
> > Or is there another set of nasty stuff lurking somewhere else?
> >
> 
> I did not smell anything nasty yet.
> 
> > Thanks,
> > 
> > 	M.
> > 
> > From cf64943fbd34b626d748b1fd101dbaf872bd1bb9 Mon Sep 17 00:00:00 2001
> > From: Marc Zyngier <maz@kernel.org>
> > Date: Sat, 5 Dec 2026 18:12:31 +0000
> > Subject: [PATCH] KVM: s390: arm64: Allow asm/foo.h directives in inherited
> >  arm64 code
> > 
> > Make sure that:
> > 
> > - arch/arm64/include/arm64 is in include path for code inherited
> >   from arm64
> > 
> > - asm/foo.h can be located in arch/arm64/include/arm64 by having
> >   an "asm" symlink pointing to that same directory

Believe if or not, I find it almost impossible to write arch/s390, and
automatically revert back to arch/arm64... Please translate
accordingly.

> > 
> > This ensures that any foo.h include file that has is present in
> > arch/arm64/include/arm64 can be reached using <asm/foo.h>, and
> > avoids other unsavoury methods.
> > 
> 
> This has one side effect: All files in <..>/arm64/ can be reached
> directly. IMO tolerable, but requires vigilance when adding includes to
> use the arm64/header.h path.

If you want to address that, you need a different hack:

- arch/s390/include/arm64 contains stuff that is s390-specific

- arch/s390/include/arm64/asm contains stuff that is a "rewrite" of an
  existing arm64 file

Yes, the distinction is extremely subtle, and I'm not sure I grasp it
myself. More coffee needed.

In any case, I hope this paves the way for something more manageable.

Thanks,

	M.

-- 
Without deviation from the norm, progress is not possible.
