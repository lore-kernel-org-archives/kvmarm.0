Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505005;
	b=f4+SlYZewGeaadNzZprEOnVRRManRCjiEo/bagM5vai0R0JZE1Jo7FOcZuknejLLu2e5
	 SKM1GiNaplW5Jsho2DTsFAzPGjoregsrd8c35CRXpIJcBe6xOm+sit4ixhkj/B9coSDLR
	 QfCLBvngUwdBHItQR53wNnrVpZh2HyKhEAF0q+FD4miJulf8/CxgrRVax+a+N+lWZQ4qL
	 9xDlmh6i+yGQdRxhMD2Y67S1SLqgMbw5A0ZEVbx3gkWkhhorC/EZTN0dlDOL2/enXu+v9
	 2jBQ50naCGCh5KF7dN+mN0ZELSNoER/rvg8Fs3GblTPzYsYAadhDC+mZF2XB1cCHTXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=E6KaGrrR/fi+fWM1jp0NXer4ABiyn6LHwAeWc1FeN1k=;
	b=jenzzZuk951PVU0nR6Cz6qTmlhX6jq1/R4YGESgfFAVrX6tqpE1/XBBbDQkiBfUAB7dg
	 B79Zu35n0Ya4mof2H7UNgqwaaK2FQtoft14N9cv0S2yHRATcYNYyRnMU8nSiB1NHq3+C7
	 G/BxKxWxvD1u1yuKtN0xf6re/hlYFJfBPl8ui7KUSS1H2u0rQWEGwI7HSe6APRPGlLxNK
	 W1MVEC/Pu9taDJof/hDxq+Psb00KJh4pjkNGmA+qab0DaAClrQqghUAysfXHS5kYAe3zA
	 fKd+1yUd5omgT/Qt+L+MUPVt5ukt/od+pEry1G7OXLTLttSPZMzEK02t5wqCBSoCxfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=gEkxVvxF;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1E9E606A31D
	for <kvmarm@lists.linux.dev>; Thu, 17 Dec 2026 10:56:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1E9E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=gEkxVvxF
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so756244a12.2
        for <kvmarm@lists.linux.dev>; Thu, 17 Dec 2026 02:56:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797505003; x=1798109803; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E6KaGrrR/fi+fWM1jp0NXer4ABiyn6LHwAeWc1FeN1k=;
        b=gEkxVvxFNdiJvQPDkwpv4SpzGsyUaZw61P/sZoAptp5wDgeCAzGHzImpeI6xohT//h
         k3yB3Xcqvvzm6cO+XBTyLCoGd02YrNp71Zf7XmwsA1ks/OQZzTr+hQ0T9qWduMAUhahy
         UMSa0G5RSnGdqvKDTgM18nZPYLNS1ug7/t8BM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797505003; x=1798109803;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E6KaGrrR/fi+fWM1jp0NXer4ABiyn6LHwAeWc1FeN1k=;
        b=sobSImk84yS+qyh4M35flLJsOY/RtvHriuc+o/kS4tQHr04x5cqnlROccZuOkKNO6y
         5ga5B4c99kvlS+3KAJb3g7IJ9vkcuGN9mprrl0u5chzNo56gft4auWj4xfDsqlT+ydQ3
         yo4Z1QzHU9BXon0k75FnRaVRYNJ9LYcOz735MVsyC2Rq+CBY4RfoXtMSbEbTRWZ40Bk5
         K5oaR7nTOw7rgIm2mrjvegog6034BkQ9xtJb7FEUbzaJDl41hTo9zJjgaAmC6o+iQ3iL
         zQwWb1xR5b16Y7FJA0mvL0KQt/yxv58BKq3Aaxe6NoHwO8cA670btxYvgblREvYYbyOi
         NYXA==
X-Forwarded-Encrypted: i=1; AL+hErGLYtOakjMafQAOMYDV4GdIz/T2faxgKSLwUGVzhx2rd1mfwNsrXrGq28JqWkW/O2PXJjNxTVU=@lists.linux.dev
X-Gm-Message-State: AB4q+uE2/WGnfTXuE5I1p6i+ZSQPOCz0AJ/EF5EkXgEcgZ4xrDef5co3
	9rxDo4pxKzQm4Zrcr0v+SdKkR+Fl1pT2o4WsACtcB/Jh6Qd1yr1igbWa73YWCZsSTg==
X-Gm-Gg: AZFdTZdwVzSnFdT+ntu9ehCYKX2ljpnQLeGY/s3n+3DuX3fxWb2pCapilw00dKXj3Tz
	x/a1Vo2ArtA/ICPkaafymtimn/l4turGcsos3z+C8Zw/WmsNlW9/IM1CKx+h4ycYTMI8amzyqN+
	4n3KrYYZlycHN+mC866OJmn5RvKFuVK4Y1UHFLKjaak9H1doiJtygFqgLrDfJec77wYjttdZS6t
	aiP7nuqbRDuZpuouZXdRM0bHSVLz6UpIpGkgBtAvrBV76srFht1xVeJg/RkYNk5R+FWYqClR2Fv
	+SdWwY7fTVzD6aRhT6zkrI8dlpEKWuXnKCBrbeZgHnc2Bvx+MC9L84TmveYFOFuF3Wb17GQG4Gb
	bs08uNbvyceQaTkbSVudXxGunmTy2/oKU3iOYd9CJkPX+7Dj/fdITgcxGAHmvWE0KXBzrHv1uI3
	Z7u75zOWtWZGQ3kkAhOI5xYQiihu2hsKmM6tW8G3WUglozuOTjuovvZd7wInDZZImFdliUrouBE
	jKGCkB6E+Nfkl5CmRyEwP9ytvOzFSVGrBlmVzOlf8B9tpqHUdMD2hwPHERjMqDHwhzlibGC+p9v
	XFtkHZG6YPdAX35EFh2x3/EMbm0jNw5/XccZ4sR3d3ddO+Gi1Wl+
X-Received: by 2002:a05:6402:a6d1:20b0:6c5:ca00:5d99 with SMTP id 4fb4d7f45d1cf-6cb364418e0mr666487a12.35.1797505003094;
        Thu, 17 Dec 2026 02:56:43 -0800 (PST)
Received: from google.com ([2a02:a31b:20c3:6680:a24:689a:8e14:1cdc])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d7f8bsm2721651a12.31.2026.12.17.02.56.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:56:41 -0800 (PST)
Date: Thu, 17 Dec 2026 11:56:31 +0100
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
Message-ID: <ayO_38LxPPR4GTQD@google.com>
References: <20261014162126.964330-1-maz@kernel.org>
 <CABgObfYVHtFGopM=vCY2vt2N-CON=_5BN4YFiZknwvyrgP5mfw@mail.gmail.com>
 <86qzhs1ay2.wl-maz@kernel.org>
 <CABgObfbkbEY_MuD7Y=Y1GYSrHjp=nKfE8-Vy+QHqKMyCVurJ9Q@mail.gmail.com>
 <86pkxc1acv.wl-maz@kernel.org>
 <ayLFJ7nnvZYeYCsR@google.com>
 <874iccoq1m.wl-maz@kernel.org>
 <ayMiXmS0ZSW2f4zp@google.com>
 <861p7guwxu.wl-maz@kernel.org>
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
In-Reply-To: <861p7guwxu.wl-maz@kernel.org>

On Thu, Dec 17, 2026 at 08:35:09AM +0000, Marc Zyngier wrote:
> On Wed, 16 Dec 2026 23:44:30 +0000,
> Dmytro Maluka <dmaluka@chromium.org> wrote:
> > It would be actually nice if we could reuse this allocator on x86 (its
> > implementation looks largely arch-agnostic anyway), if not the
> > unfortunate x86 HW limitation I mentioned.
> 
> Ultimately, if TLB invalidation requires IPIs, you are going to need
> to handle that one way or another, even if that means doing it in a
> very specific critical section. That, or invent your own RCU-like
> mechanism to allow the publishing of new data to the other CPUs.

Keeping interrupts completely disabled in the hypervisor (so that the
hypervisor doesn't meddle in the host's interrupts, modulo NMIs) is an
advantage I wouldn't like to lose.

We can surely do a deferred stage-1 TLB flush upon the next VM-exit to
the hypervisor on a remote CPU (haven't tried that yet though).

BTW this problem is only about hyp stage-1, not about host or guest
stage-2 (as we can always kick a CPU out of guest mode to let it flush
its stage-2 TLB).

> > A standalone sub-page allocator inside this
> > hypervisor (as opposed to relying on host-side page-granular
> > allocations) is not a prerequisite for functional equivalence to regular
> > KVM, it is just an efficiency thing, correct?
> 
> We're running VMs on devices that have less than 8GB of RAM, where the
> host OS is the epitome of bloat, where carve-outs and overhead of
> memory management are already frowned upon. At this stage, being
> efficient is pretty much a make or break choice.

FWIW so are we, with the same exact bloated host OS. :) We just haven't
encountered a case when occasional page-granular donations of a few
structs like struct kvm and struct kvm_vcpu were an actual pain point
on x86.
