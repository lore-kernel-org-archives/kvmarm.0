Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496513;
	b=AGnFR2icrY4G+/HcbrRlnFdU9zD5vZtsqaoF6D9Af2uR+PYwhFlbjj8+Cs6Hy3RWJsk7
	 rCweOMF0kAXuo7Eduy6iHNq5MGgB+Nt/UKje3W7mJ87nHPzFkqsBUJM6RXcgYyiXUEMdp
	 5mHBFL7sJo/bfECrABxhOvz/VCjvKujuwbo+VvRLEUq6fOXGvW7QnE1rGVxWyBTUMkC7o
	 W1yC6O7Q5+kDyuidkw3yRWkbHE51S+D2qU/5bYn/Y9SudoCCxb/UsHaXz05aJF3ult3OG
	 DHMAtlO0q0a5gmspaSObGlBqyV+B6ssK7UUhQZmx/lss8zeqEOKeHEYCYrLuJ2pINfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496513;
	h=Received:DKIM-Signature:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-SA-Exim-Connect-IP:X-SA-Exim-Rcpt-To:
	 X-SA-Exim-Mail-From:X-SA-Exim-Scanned;
	bh=tvl6sYD7HE6Y1+Ok9QQDkcU3I/h5Qg5dV3s+OCNQwlI=;
	b=341kTbdIr+HCB3xzYfrfW27zq93zAo6CPzv/trUOdWdi/Id4dSh4fGl7W4BTsHo0t6RO
	 qOzOg9DhdyDtuBEwpbVghq/V0drjsjDL5+s0hyObke5vQZTuPw7aa9dn0jXxLNPfNqTEf
	 /KAvFx6nyL89hdhA/1eZy+ikxVKa9YkVCa79/+qVv1Z9EnBd2Q4333U2iY+nTD/J54qrl
	 v+/yK7lGFRRu7FrpYILB3um7AC6nqNIs0/501HxXs4WwdekS7Z1xuzvYf6zWHUCZk0xi8
	 xWznTAvwhLfwglBsysgLO9C3WxtyKY/koigJJSQoo0AWujheG0V0vEcXgPrDAa8mlAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAb6dzoT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87DAD606A6A2;
	Thu, 17 Dec 2026 08:35:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAb6dzoT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA46F1F01569;
	Thu, 17 Dec 2026 08:35:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797496513;
	bh=tvl6sYD7HE6Y1+Ok9QQDkcU3I/h5Qg5dV3s+OCNQwlI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=cAb6dzoTcHc/yTLpGHaFu/iKYm2RHPc4Wl8qEoFzjZIx2zZU1Og8C6laY0NM4TTSr
	 gXkSl4vJcrpS2ovhlGpf2AXGlYms/qzrNMu4ZgkkpPudEk6kJjBPTrpohPCyhzzUD5
	 I3ofJPPNsL0/7hAntNjaF84zx67bC//WshpGc3N9uIs0oW6QqS7ipqIzhpJhLIJgyt
	 JquU2nEvTW5DLUSOeXfoZLhYkBomDjfM63qNykWn4h0g1pwTlhQ1LNhuFaUsPrqTaT
	 kay7qfT+ZRS4+pJrqtmmiHLCngYjScMt78rw5ZPlc7jSrLM5t13PYHBR2YSbitqTe8
	 wcnEVEpbjDb4g==
Received: from sofa.misterjones.org ([185.219.108.64] helo=goblin-girl.misterjones.org)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xe6xC-0000000CVzA-1paC;
	Thu, 17 Dec 2026 08:35:10 +0000
Date: Thu, 17 Dec 2026 08:35:09 +0000
Message-ID: <861p7guwxu.wl-maz@kernel.org>
From: Marc Zyngier <maz@kernel.org>
To: Dmytro Maluka <dmaluka@chromium.org>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Amit Machhiwal <amachhiw@linux.ibm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Colton Lewis <coltonlewis@google.com>,
	Eric Auger <eauger@redhat.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Gautam Menghani <gautam@linux.ibm.com>,
	Gavin Shan <gshan@redhat.com>,
	Gokul K <gokul02k@gmail.com>,
	Hemanth Selam <hemanth.selam@gmail.com>,
	Hiroyuki Katsura <hk590@cam.ac.uk>,
	Itaru Kitayama <itaru.kitayama@fujitsu.com>,
	Jack Thomson <jackabt@amazon.com>,
	Jiaqi Yan <jiaqiyan@google.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Jonathan Davies <jonathan.davies@nutanix.com>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Leonardo Bras <leo.bras@arm.com>,
	Like Xu <likexu@tencent.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	Nina Schoetterl-Glausch <nsg@linux.ibm.com>,
	Oliver Upton <oupton@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Sascha Bischoff <sascha.bischoff@arm.com>,
	Sean Christopherson <seanjc@google.com>,
	Sebastian Ene <sebastianene@google.com>,
	Sebastian Ott <sebott@redhat.com>,
	Shen Yongchao <grayhat@foxmail.com>,
	Shuai Xue <xueshuai@linux.alibaba.com>,
	Stefan Teodorescu <fane@google.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Steven Price <steven.price@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Tharit Tangkijwanichakul <tharitt97@gmail.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Wang Han <wanghan@linux.alibaba.com>,
	Wei-Lin Chang <weilin.chang@arm.com>,
	Will Deacon <will@kernel.org>,
	Yuan Yao <yaoyuan@linux.alibaba.com>,
	Zenghui Yu <zenghui.yu@linux.dev>,
	Zenghui Yu <yuzenghui@huawei.com>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	Chuanxiao Dong <chuanxiao.dong@intel.com>,
	Grzegorz Jaszczyk <jaszczyk@chromium.org>,
	Vineeth Pillai <vineeth@bitbyteword.org>,
	Aashish Sharma <aashish@aashishsharma.net>
Subject: Re: [GIT PULL] KVM/arm64 updates for Linux 7.4
In-Reply-To: <ayMiXmS0ZSW2f4zp@google.com>
References: <20261014162126.964330-1-maz@kernel.org>
	<CABgObfYVHtFGopM=vCY2vt2N-CON=_5BN4YFiZknwvyrgP5mfw@mail.gmail.com>
	<86qzhs1ay2.wl-maz@kernel.org>
	<CABgObfbkbEY_MuD7Y=Y1GYSrHjp=nKfE8-Vy+QHqKMyCVurJ9Q@mail.gmail.com>
	<86pkxc1acv.wl-maz@kernel.org>
	<ayLFJ7nnvZYeYCsR@google.com>
	<874iccoq1m.wl-maz@kernel.org>
	<ayMiXmS0ZSW2f4zp@google.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-SA-Exim-Connect-IP: 185.219.108.64
X-SA-Exim-Rcpt-To: dmaluka@chromium.org, pbonzini@redhat.com, amachhiw@linux.ibm.com, catalin.marinas@arm.com, coltonlewis@google.com, eauger@redhat.com, fuad.tabba@linux.dev, gautam@linux.ibm.com, gshan@redhat.com, gokul02k@gmail.com, hemanth.selam@gmail.com, hk590@cam.ac.uk, itaru.kitayama@fujitsu.com, jackabt@amazon.com, jiaqiyan@google.com, joey.gouly@arm.com, jonathan.cameron@oss.qualcomm.com, jonathan.davies@nutanix.com, kmehltretter@gmail.com, leo.bras@arm.com, likexu@tencent.com, ljs@kernel.org, broonie@kernel.org, nsg@linux.ibm.com, oupton@kernel.org, rdunlap@infradead.org, sascha.bischoff@arm.com, seanjc@google.com, sebastianene@google.com, sebott@redhat.com, grayhat@foxmail.com, xueshuai@linux.alibaba.com, fane@google.com, seiden@linux.ibm.com, steven.price@arm.com, rostedt@goodmis.org, suzuki.poulose@arm.com, tharitt97@gmail.com, vdonnefort@google.com, wanghan@linux.alibaba.com, weilin.chang@arm.com, will@kernel.org, yaoyuan@linux.alibaba.com, zenghui.yu@linux.dev, yuzeng
 hui@huawei.com, kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, chuanxiao.dong@intel.com, jaszczyk@chromium.org, vineeth@bitbyteword.org, aashish@aashishsharma.net
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false

On Wed, 16 Dec 2026 23:44:30 +0000,
Dmytro Maluka <dmaluka@chromium.org> wrote:
>=20
> On Wed, Dec 16, 2026 at 09:48:21PM +0000, Marc Zyngier wrote:
> > On Wed, 16 Dec 2026 17:06:47 +0000,
> > Dmytro Maluka <dmaluka@chromium.org> wrote:
> > >=20
> > > On Wed, Oct 14, 2026 at 06:05:20PM +0100, Marc Zyngier wrote:
> > > > On Wed, 14 Oct 2026 17:56:40 +0100,
> > > > Paolo Bonzini <pbonzini@redhat.com> wrote:
> > > > >=20
> > > > > On Wed, Oct 14, 2026 at 6:52=E2=80=AFPM Marc Zyngier <maz@kernel.=
org> wrote:
> > > > > >
> > > > > > On Wed, 14 Oct 2026 17:30:50 +0100,
> > > > > > Looks pretty good to me:
> > > > >=20
> > > > > Good, applied (I idly wonder what the x86 maintainers would think=
 of
> > > > > KVM growing a memory allocator...).
> > > >=20
> > > > If x86 ever grows something like pKVM, I have no doubt that this wi=
ll
> > > > be a requirement, just like the whole caretaker thingy will eventua=
lly
> > > > grow into a full-blown hypervisor.
> > > >=20
> > > > Bloat knows no boundary!
> > >=20
> > > FWIW in our out-of-tree pKVM/x86 implementation we are not using an
> > > allocator like this. We keep using the "legacy" method that arm64 used
> > > to use, i.e. the host allocates contiguous page-aligned memory for
> > > hypervisor's structures and donates them in-band in hypercalls. For x=
86
> > > use cases (i.e. without TrustZone in the picture, etc) that seems to
> > > work well enough so far.
> >=20
> > If you don't need it, that's absolutely fine. pKVM/arm64 has the need,
> > and what it needs it gets. It is that simple.
>=20
> Sure, I don't question its usefulness.
>=20
> It would be actually nice if we could reuse this allocator on x86 (its
> implementation looks largely arch-agnostic anyway), if not the
> unfortunate x86 HW limitation I mentioned.

Ultimately, if TLB invalidation requires IPIs, you are going to need
to handle that one way or another, even if that means doing it in a
very specific critical section. That, or invent your own RCU-like
mechanism to allow the publishing of new data to the other CPUs.

>=20
> > > And we couldn't really use this arm64's allocator as is. Dynamically
> > > mapping and unmapping hypervisor VAs to arbitrary PAs requires flushi=
ng
> > > TLB for hyp stage-1 for all CPUs immediately upon an unmap, which we
> > > can't just do, since on x86 (at least on Intel) flushing a remote CPU=
's
> > > TLB requires sending an IPI to that CPU (or any other way to interrupt
> > > it), while interrupts are disabled in the hypervisor.
> >=20
> > Sorry, but I can't bring myself to care about lesser architectures ;-)
> >=20
> > >=20
> > > So we have to avoid modifying any hyp stage-1 mappings at runtime (we
> > > can remove and re-add mappings, but not change them), in particular to
> > > avoid re-mapping a VA to a different PA. That might seem quite
> > > restrictive, but, well, pKVM is supposed to be a small simple
> > > specialized hypervisor.
> >=20
> > No. pKVM is supposed to be a *useful* hypervisor, and not a limited
> > toy. It is expected to be strictly equivalent to the "full fat" KVM,
> > only with added CoCo guarantees. Every aspect of it that is not in
> > line with KVM is a bug that will eventually have to be fixed.
>=20
> Sure, by "pKVM" here I meant the small trusted hypervisor responsible
> for the CoCo guarantees (i.e. the EL2 part in the arm64 case), not the
> whole KVM/pKVM stack.

This is what I am talking about. This "small" hypervisor is bound to
grow enormously and end-up being a full blown, Xen-like hypervisor
(scheduler omitted). There is no alternative to this if you want to
support the diversity of use models.

> A standalone sub-page allocator inside this
> hypervisor (as opposed to relying on host-side page-granular
> allocations) is not a prerequisite for functional equivalence to regular
> KVM, it is just an efficiency thing, correct?

We're running VMs on devices that have less than 8GB of RAM, where the
host OS is the epitome of bloat, where carve-outs and overhead of
memory management are already frowned upon. At this stage, being
efficient is pretty much a make or break choice.

But again, none of this is imposed on you. pKVM on arm64 is not
designed to be portable to another architecture, and if x86 requires
different compromises, so be it.

	M.

--=20
Without deviation from the norm, progress is not possible.
