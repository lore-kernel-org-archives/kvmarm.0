Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797464684;
	b=1NWXyqOFzDNmpCEMFbo+VXTZ432DlXusbcdNaZPO/3CrM4JZMltXv+p98Lgt3zVpw6vh
	 jXCkAFzrISSMnhSal5jgQTWuxn3lCb8E/JE1RxLDpttmskOlTa8agILw9a+foyyzZ4YQn
	 a8SyAZhVDgbMNURLdGwMhU74cnqRr+zGVLfX5ClAva4Hvqe2r62CZE2/5NxebOkSu4wyb
	 onWo3dOTDaThUsQBu++4zDpUzwtfDLq2Wqp5ApoDHJ70e865dLTVjhBhEOTGpWsuQ2Xy0
	 zvgnP40T8tgxhxyK/8CV8VVk1wGVHalhlKXrJlXp1fX9R7Qi+8Nd4MfycjMDR74R5Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797464684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=CPWK7nhj/lKcPilWH77zl25InjxS3DndoKhuTISaRmE=;
	b=eULk9Oz1poH9bD1cHVtUUjPx/0KvBR0/z1EehoCK7aIi/3zh8PvnHltKGR3+amYXlcH0
	 GPeJ9bYNoGhblufjzqzYTiHlfjbIdoAhGY44CHuvkbsA+6NCX7S8A13I/zifUF0GifdBp
	 U+geOU68ShW3FrKkbMp0AQXf5aTwCmIYnDRu7dBuVb6N4C9EPXBP43rVPaTSzOWIf/ogK
	 sTCQ4bFvT8t5MuA+oyFbP4LdezQnjyhzOQELN58EyZu42yPEa2XuAs0hGzKejqkpilChS
	 jShjZbNTGKWzGntB2zDOEGgB/bZcHylPIUfqLk8sHBEHbX8pmFpGif13z7xCADgjHeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ce2Xd+vF;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C78E606A320
	for <kvmarm@lists.linux.dev>; Wed, 16 Dec 2026 23:44:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C78E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ce2Xd+vF
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6c8e6b96538so104441a12.2
        for <kvmarm@lists.linux.dev>; Wed, 16 Dec 2026 15:44:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797464682; x=1798069482; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CPWK7nhj/lKcPilWH77zl25InjxS3DndoKhuTISaRmE=;
        b=ce2Xd+vFhjmT9qxJd6791dh0SX2DzJNgNbNzwlLEMA4XZjMx6thZEBnXu06HHBjpTS
         OIgNpdy0N3OcOJ7wQ/6DrrMwb2v2MTDnetYv+J1U8mr9EtJaGzd7r8GzLtmx9q/EJpKG
         ZcCoRbwHZn+56UiRzCwOqaljMn37j9ZT5XUAI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797464682; x=1798069482;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CPWK7nhj/lKcPilWH77zl25InjxS3DndoKhuTISaRmE=;
        b=p8SAxBXtQklCTSu+7ZAbckRFwSay4RGt1VERzOIO/cJ+gph/qA/1FYou6vy6dpRQ8R
         bMyf+Uup5a0QNeU67TTCKdFgmFEbk7ZIDh1JnSUO5/J0rAqqZ0v9NfAFKlpVN3lw1l2I
         CblA1dmmIUCP62DH0DTJXNGDdXXhHhLtXnMSYIDMPk+q5mu4NcXARTYwuPEHm017KOaZ
         P8IhSyNQdq3Lo/RkcpjKVQx884Sk+zLyiegw2r+33o4ZGYVwqhaBBy7z2N4sn4YnK53C
         735MT2mVfn0H/aS8FOyTOTYJaAHDEhVe85n5Fpeg+x3a5tq7c0oRqSAzbUeRKHB19D9z
         I5Tw==
X-Forwarded-Encrypted: i=1; AL+hErHRyBs+xqwzpehEuHxiNMHknrEIkVyvgrlLTmQJAeq9uKobXMmRQMeR3Tiah1gkSI61e8ww5xQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uEetAsx5/FkaN8OcfZJ4IueJwWw6X+8FqzmuCiDSEZTh0qVelux
	ryEyOYagH+D38Ot2yGYnW2wypkvyIY34HYCXLwgw/kCHI8dQCbEe2OFH8WQkF2gzGA==
X-Gm-Gg: AZFdTZdvuEoPuL5QBGrhf7u6nOcvCARPCjYYrFC0pGtOa9gQLsvp8B20iOXphC5ZkuQ
	Ub+oHcMZd+d6GlYLYGTex8Uyyp9EXDFigpJ5hHrydqJyL1uo8m8h8/f/n0WsPUgqd97FS1mWhLr
	TN9VmJQKoey/6IlaKLMdVUWqXJvBP6ws5X/oApNQOZtRiSRkb8TQ5pU9Uxh/3bDprH23X/hvaEb
	3dmenw+ANlBI7jIqN+Kf6P52iDwmESE0sdGKv3SwqRSAVqYqawC9bXCA2tJnjeUzVDbyVzIhUhf
	IYu1pq5QVz6cRbhO2AUTlPF/yrpzpiIV65/5HhqOdF4FqWlzr/FvGK4qZI+n0k5zYP0AA3qSdYR
	qhidR+IjCwfFU4qbvem/zvUwbza+ysIVeWH38FkGUkm8tzNdFrbLKw3KSv9R1hXDhNrmB5QuspV
	7DGI+0I/p+k8ZKFLkg4LD534rChRR7BJ4sIdKfP1ZHicxBy9nJzTUsbmIViHvubUFN7xXWxz86G
	p9b9YM+/rgeErRZT/Ws/jjB7KUohhax1qpAWSX4IAjeRz9QpujM3CD/SvildfnuSjzOwlvoEsC3
	0+jjapra/BwpHItvrf9eC/E4uVlfaAqK7cWvyEu3qaMjGQoUgLGGAA==
X-Received: by 2002:a05:6402:1d52:b0:6af:a64f:bd44 with SMTP id 4fb4d7f45d1cf-6cb36041a34mr77159a12.45.1797464681958;
        Wed, 16 Dec 2026 15:44:41 -0800 (PST)
Received: from google.com ([2a02:a31b:20c3:6680:26a4:8dac:ba67:489e])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b286d2sm2232097a12.17.2026.12.16.15.44.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:44:40 -0800 (PST)
Date: Thu, 17 Dec 2026 00:44:30 +0100
From: Dmytro Maluka <dmaluka@chromium.org>
To: Marc Zyngier <maz@kernel.org>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Amit Machhiwal <amachhiw@linux.ibm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Colton Lewis <coltonlewis@google.com>,
	Eric Auger <eauger@redhat.com>, Fuad Tabba <fuad.tabba@linux.dev>,
	Gautam Menghani <gautam@linux.ibm.com>,
	Gavin Shan <gshan@redhat.com>, Gokul K <gokul02k@gmail.com>,
	Hemanth Selam <hemanth.selam@gmail.com>,
	Hiroyuki Katsura <hk590@cam.ac.uk>,
	Itaru Kitayama <itaru.kitayama@fujitsu.com>,
	Jack Thomson <jackabt@amazon.com>, Jiaqi Yan <jiaqiyan@google.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Jonathan Davies <jonathan.davies@nutanix.com>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Leonardo Bras <leo.bras@arm.com>, Like Xu <likexu@tencent.com>,
	Lorenzo Stoakes <ljs@kernel.org>, Mark Brown <broonie@kernel.org>,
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
	Wei-Lin Chang <weilin.chang@arm.com>, Will Deacon <will@kernel.org>,
	Yuan Yao <yaoyuan@linux.alibaba.com>,
	Zenghui Yu <zenghui.yu@linux.dev>,
	Zenghui Yu <yuzenghui@huawei.com>, kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org,
	Chuanxiao Dong <chuanxiao.dong@intel.com>,
	Grzegorz Jaszczyk <jaszczyk@chromium.org>,
	Vineeth Pillai <vineeth@bitbyteword.org>,
	Aashish Sharma <aashish@aashishsharma.net>
Subject: Re: [GIT PULL] KVM/arm64 updates for Linux 7.4
Message-ID: <ayMiXmS0ZSW2f4zp@google.com>
References: <20261014162126.964330-1-maz@kernel.org>
 <CABgObfYVHtFGopM=vCY2vt2N-CON=_5BN4YFiZknwvyrgP5mfw@mail.gmail.com>
 <86qzhs1ay2.wl-maz@kernel.org>
 <CABgObfbkbEY_MuD7Y=Y1GYSrHjp=nKfE8-Vy+QHqKMyCVurJ9Q@mail.gmail.com>
 <86pkxc1acv.wl-maz@kernel.org>
 <ayLFJ7nnvZYeYCsR@google.com>
 <874iccoq1m.wl-maz@kernel.org>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <874iccoq1m.wl-maz@kernel.org>

On Wed, Dec 16, 2026 at 09:48:21PM +0000, Marc Zyngier wrote:
> On Wed, 16 Dec 2026 17:06:47 +0000,
> Dmytro Maluka <dmaluka@chromium.org> wrote:
> > 
> > On Wed, Oct 14, 2026 at 06:05:20PM +0100, Marc Zyngier wrote:
> > > On Wed, 14 Oct 2026 17:56:40 +0100,
> > > Paolo Bonzini <pbonzini@redhat.com> wrote:
> > > > 
> > > > On Wed, Oct 14, 2026 at 6:52 PM Marc Zyngier <maz@kernel.org> wrote:
> > > > >
> > > > > On Wed, 14 Oct 2026 17:30:50 +0100,
> > > > > Looks pretty good to me:
> > > > 
> > > > Good, applied (I idly wonder what the x86 maintainers would think of
> > > > KVM growing a memory allocator...).
> > > 
> > > If x86 ever grows something like pKVM, I have no doubt that this will
> > > be a requirement, just like the whole caretaker thingy will eventually
> > > grow into a full-blown hypervisor.
> > > 
> > > Bloat knows no boundary!
> > 
> > FWIW in our out-of-tree pKVM/x86 implementation we are not using an
> > allocator like this. We keep using the "legacy" method that arm64 used
> > to use, i.e. the host allocates contiguous page-aligned memory for
> > hypervisor's structures and donates them in-band in hypercalls. For x86
> > use cases (i.e. without TrustZone in the picture, etc) that seems to
> > work well enough so far.
> 
> If you don't need it, that's absolutely fine. pKVM/arm64 has the need,
> and what it needs it gets. It is that simple.

Sure, I don't question its usefulness.

It would be actually nice if we could reuse this allocator on x86 (its
implementation looks largely arch-agnostic anyway), if not the
unfortunate x86 HW limitation I mentioned.

> > And we couldn't really use this arm64's allocator as is. Dynamically
> > mapping and unmapping hypervisor VAs to arbitrary PAs requires flushing
> > TLB for hyp stage-1 for all CPUs immediately upon an unmap, which we
> > can't just do, since on x86 (at least on Intel) flushing a remote CPU's
> > TLB requires sending an IPI to that CPU (or any other way to interrupt
> > it), while interrupts are disabled in the hypervisor.
> 
> Sorry, but I can't bring myself to care about lesser architectures ;-)
> 
> > 
> > So we have to avoid modifying any hyp stage-1 mappings at runtime (we
> > can remove and re-add mappings, but not change them), in particular to
> > avoid re-mapping a VA to a different PA. That might seem quite
> > restrictive, but, well, pKVM is supposed to be a small simple
> > specialized hypervisor.
> 
> No. pKVM is supposed to be a *useful* hypervisor, and not a limited
> toy. It is expected to be strictly equivalent to the "full fat" KVM,
> only with added CoCo guarantees. Every aspect of it that is not in
> line with KVM is a bug that will eventually have to be fixed.

Sure, by "pKVM" here I meant the small trusted hypervisor responsible
for the CoCo guarantees (i.e. the EL2 part in the arm64 case), not the
whole KVM/pKVM stack. A standalone sub-page allocator inside this
hypervisor (as opposed to relying on host-side page-granular
allocations) is not a prerequisite for functional equivalence to regular
KVM, it is just an efficiency thing, correct?
