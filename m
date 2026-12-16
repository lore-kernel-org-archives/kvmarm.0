Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440820;
	b=KsTTykHkySHRjQ9WfWF1oOnsD0YWzsESqxh6vjpj0HTbdtpNlcukI1u73d4BMqhB6+BP
	 nNlJ0Ry39+AFZR3gAd3Q29WPP2KB3EpIx+8ILZssUnz6yBjqESzLf5/250ICRuwkvzG81
	 4Z0PLr9jsu6kFGQzWLzS1t2Y47G3D7ZwhoVz2fsAqiBQ3Y/NOFDayoBLcXtVVzbtIb22Y
	 z8OXiZnyNzLUv41wTINg8I9kaW/F63BdY42oJ0+hXtRSP/zL22jLxTQuGPngKapT+VIbL
	 xmz5zOZXM9oGt4PJbaCsc6ko65GlfscUM37s0eR4ZhXtbA2FMzy+LtvLNXDzobeTpYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=UaVZ3ow+GuBSv+d8hU925sZmglL3Kp0mIVpIsx22jb8=;
	b=dObsbFb5mRqm4NBEP12M3SspPSYwpd3zO/ge4FSOhe9kRkrYIf6++z/hsPW+uCwYiq9A
	 tfpthdgIfv9aYVt6RgPAu6YWSVAqkwB9uY3tJn5USNYByxxKNjaeatIZFxRLHCxbwMOHs
	 cRmOdID4OUhkP3K+L5l9NBBQwXPkY13Lamhsd5d7NRLleGLOKagWBi/SueE7uHw9sa7hz
	 uKeTD5boDL3aAZCT1aM+NI9yBmow4LO9C8iQxCr34j9L2EqqvSTAUXo7tAMT5exDmJtIy
	 r9ba16S4rTXwtHb63Nvp1AlKR1sRVjYxUZF5Q5qkSJ322GHKJPLGTsJIoz8HyRCVaQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=BwyBtcTu;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44EB7606A324
	for <kvmarm@lists.linux.dev>; Wed, 16 Dec 2026 17:07:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44EB7606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=BwyBtcTu
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-492690dd5daso1793297f8f.1
        for <kvmarm@lists.linux.dev>; Wed, 16 Dec 2026 09:07:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797440818; x=1798045618; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UaVZ3ow+GuBSv+d8hU925sZmglL3Kp0mIVpIsx22jb8=;
        b=BwyBtcTuRW2T6COv9T3xSONeneoQoGHaXhe8xxWHNFMRHqPBnTTRULkyaG24nHjk/9
         27JJC41LWXLswK15X4JKG3fBf7/4MtBccDziaQ79XeSkrnTiASvSDu6BZMq5jRAOENfa
         F6nPXVbqnIOIP5h8+IK2cfQ7mUJWJOxqQvBpI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440818; x=1798045618;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UaVZ3ow+GuBSv+d8hU925sZmglL3Kp0mIVpIsx22jb8=;
        b=xQ/QdUZZxnmVgy2V4oG7rRmCUKCz5tqIAWt1+eB5jiZbxUf6D2Tezvq2lJk4nDYw62
         b6oed4NfEO8qAV3Sn1b5pHboG6vX+YlTOsDdMfTLMy7XU0JwH8bMSVg9HkxV0IG4bLpZ
         BVvVanKibNx6jgPh9miePLUZJ7O/tSlieZsHOrJ+8YWhtKrhmVV1vhbt8h4qzHOJBJFM
         y0ZsIV+8ZJkyjcxa+K0BKQpb8dOlNvIH4C1ajeJjlUvc3YmCjcBbkv0t3X9rjLhZCcRi
         GnYsldA9PJxWXKocOAvCkGq8gsDFnEvqpnLQZlGP6M95zFCyQ+KiALSL6m3Bdi/O4/ID
         JRMg==
X-Forwarded-Encrypted: i=1; AL+hErHhClbKhS6cw/jotzta0+Hz10QJgxVR2TdGq0Z9cWWnzXQsRG0CFm5pogubfR/uJmxy0b85Gf8=@lists.linux.dev
X-Gm-Message-State: AB4q+uEe7sY1sSnGZkslh/5Xyso3sfgxC4TcS53nAKoXJ8SD/ZU3CqOc
	DuvDbKL0IyYVxoPxroWX9yK3ubs/ZW80nKaxwsYEtXxG+vuXvJ3cqLUa/bpUA+aQVA==
X-Gm-Gg: AZFdTZfEePJqvwAMu3279Tg8w4DRpdQ8hsrkbaZMED9K6HtU2sfkp9XmaSm5NpNO8UB
	OQHjlfRwW5e20KWMCy03VnEpaJ1lr9EEv9TArTvXWyg3mbsNyMo31ZNMHPkmJo7sJsDTrwPbbda
	Inq1NKr8k1nMeuxtOCH9w3QPxmuwn1EXXxbbpbgo9xlTwKqqE85tryzVK5BM1qN6Jc67B15EKQ0
	ESSHhMp9AuJhiS6QpZ7Ndu8WhawalySfufnmYfMplg2nh3JQe3i3xBbC1sA2HmWUpATdAuOHlnK
	+XJB2796TeftV8m0egoF5A3bCJcnuZKF4pUB8dBkZIyrY/dWqhrm65Dx+/pt6LkhhAHCEDmt8vk
	MuHel6a6+VAgZqCqPruQo+rCTL8Qw+MzZwi2ZNOEGTKB3pBd/jorJeMW+tPaFRQ+IoC54mwi/m+
	WucoZzdF7uFWo8FpC/3o5MLAeCatOKS30zcOUHTN3ZiZvgMpS/I2a7dWykWNazbaMV5m20i8KaI
	cr0OTbDJHKK3hYqMwZs1nMoDTyG736ZqIegzo0YHbtk/zwnFC37cGxwwkOZ/aUNfZVCc8h86IXl
	mg0/FtbTki9biQXX5pu23KRfA0M/6K5kt7NImCqivHoLOuYQt7k2MP2FRvv17IT03U83wTCcu35
	0RSxzM54MoA==
X-Received: by 2002:a05:6000:18a6:b0:4d1:45e4:6e12 with SMTP id ffacd0b85a97d-4ea7a8868b4mr6466542f8f.3.1797440818490;
        Wed, 16 Dec 2026 09:06:58 -0800 (PST)
Received: from google.com ([2a00:79e0:285b:8:43a5:5ff1:c524:df1c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm7175948f8f.10.2026.12.16.09.06.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:06:58 -0800 (PST)
Date: Wed, 16 Dec 2026 18:06:47 +0100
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
Message-ID: <ayLFJ7nnvZYeYCsR@google.com>
References: <20261014162126.964330-1-maz@kernel.org>
 <CABgObfYVHtFGopM=vCY2vt2N-CON=_5BN4YFiZknwvyrgP5mfw@mail.gmail.com>
 <86qzhs1ay2.wl-maz@kernel.org>
 <CABgObfbkbEY_MuD7Y=Y1GYSrHjp=nKfE8-Vy+QHqKMyCVurJ9Q@mail.gmail.com>
 <86pkxc1acv.wl-maz@kernel.org>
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
In-Reply-To: <86pkxc1acv.wl-maz@kernel.org>

On Wed, Oct 14, 2026 at 06:05:20PM +0100, Marc Zyngier wrote:
> On Wed, 14 Oct 2026 17:56:40 +0100,
> Paolo Bonzini <pbonzini@redhat.com> wrote:
> > 
> > On Wed, Oct 14, 2026 at 6:52 PM Marc Zyngier <maz@kernel.org> wrote:
> > >
> > > On Wed, 14 Oct 2026 17:30:50 +0100,
> > > Looks pretty good to me:
> > 
> > Good, applied (I idly wonder what the x86 maintainers would think of
> > KVM growing a memory allocator...).
> 
> If x86 ever grows something like pKVM, I have no doubt that this will
> be a requirement, just like the whole caretaker thingy will eventually
> grow into a full-blown hypervisor.
> 
> Bloat knows no boundary!

FWIW in our out-of-tree pKVM/x86 implementation we are not using an
allocator like this. We keep using the "legacy" method that arm64 used
to use, i.e. the host allocates contiguous page-aligned memory for
hypervisor's structures and donates them in-band in hypercalls. For x86
use cases (i.e. without TrustZone in the picture, etc) that seems to
work well enough so far.

And we couldn't really use this arm64's allocator as is. Dynamically
mapping and unmapping hypervisor VAs to arbitrary PAs requires flushing
TLB for hyp stage-1 for all CPUs immediately upon an unmap, which we
can't just do, since on x86 (at least on Intel) flushing a remote CPU's
TLB requires sending an IPI to that CPU (or any other way to interrupt
it), while interrupts are disabled in the hypervisor.

So we have to avoid modifying any hyp stage-1 mappings at runtime (we
can remove and re-add mappings, but not change them), in particular to
avoid re-mapping a VA to a different PA. That might seem quite
restrictive, but, well, pKVM is supposed to be a small simple
specialized hypervisor.
