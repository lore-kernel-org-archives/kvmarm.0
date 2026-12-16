Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457468;
	b=oUutxb6KcvNZxOLTfJ94GiwxOFMFrTSffI+SNmTfpe60qwavHhQnSr24lVv+dc7jIc2N
	 rslgR7a+1JI7mYeVIIcsjHMOzb/wA0+ExvFBxHjYsZPdL4GJ6l9jpPeQ7l7dZNZmCFwbi
	 V4Gsyj2qWHH+Oxo+hy/Q7xv/ws1wPPVIk8pAYcptAW/jQWLHnPdiHpYDCBTNKM3D8bc8S
	 xad8f8AyDL6kl7nQ86JZDrx/fgW9AxrTAipjue2RnHZp5zsCOOZAnTjcGtWPSlfGdxOZs
	 onqXxOEdG7sKHH5wby5v1+k83dN2icr0MAYhj/gEJhHVY02Om/O8zU/tyLjptye63Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457468;
	h=Received:DKIM-Signature:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-SA-Exim-Connect-IP:X-SA-Exim-Rcpt-To:
	 X-SA-Exim-Mail-From:X-SA-Exim-Scanned;
	bh=3zHipBPKF589T6u1nUkSrZayG9+q/WrJ9RtcMnMhuxg=;
	b=DQQj1YA1QZXF0KIoyQyBwXpbrCqNFJKHrh6rw0NmDt3hKA+uMDgdMtwgis9Kg3acDa3O
	 bgkXdmx8l0bXJni9r7qcdVJwjentwD91V2QRb1pm+q5XUF36T/3uBt33ZifX3tOjGc8RI
	 u+1gzwKy7Z+xuBOWjCY35F+oLTtGv8CxSsTqhjt5yLZw3bnBTP2YwxGnNLvcNFHZlIFtI
	 U5EVIdAoJnlnpkoLGB3PawnxjObpE++bKjwUGUmlHXaps82ivXWEKO6ODHbI0a3xTIZXO
	 fmKDn+LBA2bL7WvKKagDXg6a0EV/334xPkSgoOrvzBC3ITb9K8O5zvvBcHMB/FxzTrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oFGPZmn9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D3BF606A68C;
	Wed, 16 Dec 2026 21:44:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oFGPZmn9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED84A1F00936;
	Wed, 16 Dec 2026 21:44:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797457468;
	bh=3zHipBPKF589T6u1nUkSrZayG9+q/WrJ9RtcMnMhuxg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=oFGPZmn94yXcaZNVumGDYSWF9D0GGhxEtPfM/csP3BqqYTNhguzXKWvRkIllkh2X5
	 QXhL0oWN4HaLEj2GDiasNrrUwObTuFjbrI6q83TGBpJSEKWJiL2Zbxaj6GDlY7IbNM
	 tNXXlt4FoVdoBVRLCo5wd0m0yUBcoE7u/l7yhvfwO7Z/+et2+vJI2ypbYHxVqA7QQL
	 oAI+3q+D6kP33O+XDe9TtsNTolI5FsakHu3YCe8MLyr+sJmbJWGNmIY02Q5aDo8Rkf
	 JLXKDoJ+RN0rW667SRbOl/XKyWbFKVhAbukxOTWd2bDQH+DJKtE+qh4EvLHc6ni+Oo
	 1u2bHPEE74L5g==
Received: from sofa.misterjones.org ([185.219.108.64] helo=lobster-girl.misterjones.org)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xdwnR-0000000CLis-1u9d;
	Wed, 16 Dec 2026 21:44:25 +0000
Date: Wed, 16 Dec 2026 21:48:21 +0000
Message-ID: <874iccoq1m.wl-maz@kernel.org>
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
In-Reply-To: <ayLFJ7nnvZYeYCsR@google.com>
References: <20261014162126.964330-1-maz@kernel.org>
	<CABgObfYVHtFGopM=vCY2vt2N-CON=_5BN4YFiZknwvyrgP5mfw@mail.gmail.com>
	<86qzhs1ay2.wl-maz@kernel.org>
	<CABgObfbkbEY_MuD7Y=Y1GYSrHjp=nKfE8-Vy+QHqKMyCVurJ9Q@mail.gmail.com>
	<86pkxc1acv.wl-maz@kernel.org>
	<ayLFJ7nnvZYeYCsR@google.com>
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

On Wed, 16 Dec 2026 17:06:47 +0000,
Dmytro Maluka <dmaluka@chromium.org> wrote:
>=20
> On Wed, Oct 14, 2026 at 06:05:20PM +0100, Marc Zyngier wrote:
> > On Wed, 14 Oct 2026 17:56:40 +0100,
> > Paolo Bonzini <pbonzini@redhat.com> wrote:
> > >=20
> > > On Wed, Oct 14, 2026 at 6:52=E2=80=AFPM Marc Zyngier <maz@kernel.org>=
 wrote:
> > > >
> > > > On Wed, 14 Oct 2026 17:30:50 +0100,
> > > > Looks pretty good to me:
> > >=20
> > > Good, applied (I idly wonder what the x86 maintainers would think of
> > > KVM growing a memory allocator...).
> >=20
> > If x86 ever grows something like pKVM, I have no doubt that this will
> > be a requirement, just like the whole caretaker thingy will eventually
> > grow into a full-blown hypervisor.
> >=20
> > Bloat knows no boundary!
>=20
> FWIW in our out-of-tree pKVM/x86 implementation we are not using an
> allocator like this. We keep using the "legacy" method that arm64 used
> to use, i.e. the host allocates contiguous page-aligned memory for
> hypervisor's structures and donates them in-band in hypercalls. For x86
> use cases (i.e. without TrustZone in the picture, etc) that seems to
> work well enough so far.

If you don't need it, that's absolutely fine. pKVM/arm64 has the need,
and what it needs it gets. It is that simple.

> And we couldn't really use this arm64's allocator as is. Dynamically
> mapping and unmapping hypervisor VAs to arbitrary PAs requires flushing
> TLB for hyp stage-1 for all CPUs immediately upon an unmap, which we
> can't just do, since on x86 (at least on Intel) flushing a remote CPU's
> TLB requires sending an IPI to that CPU (or any other way to interrupt
> it), while interrupts are disabled in the hypervisor.

Sorry, but I can't bring myself to care about lesser architectures ;-)

>=20
> So we have to avoid modifying any hyp stage-1 mappings at runtime (we
> can remove and re-add mappings, but not change them), in particular to
> avoid re-mapping a VA to a different PA. That might seem quite
> restrictive, but, well, pKVM is supposed to be a small simple
> specialized hypervisor.

No. pKVM is supposed to be a *useful* hypervisor, and not a limited
toy. It is expected to be strictly equivalent to the "full fat" KVM,
only with added CoCo guarantees. Every aspect of it that is not in
line with KVM is a bug that will eventually have to be fixed.

Maybe pKVM/x86 will one day be a thing (sorry, out of tree doesn't
count) and be more restricted in what it does, but as I said above, I
don't feel that I need to care about that.

Thanks,

	M.

--=20
Jazz isn't dead. It just smells funny.
