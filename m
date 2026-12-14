Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.253
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234895;
	b=EFjvz4aFXb3/WyOMR93EuY7dn23j2yqGs1BumaJic9fGboDtmRqg0QYzWjcgctwB4E7M
	 iNqXM4/WOlgjZyrPlJvXsY57H18ASuurayuGcytIAa3b9apiPK0TZQxdwoqIQtlNUKXrr
	 qfe1BaDJN4ww8g6q9F0Ul9zCQlJ20wX0J+HsFREpz77M7AK9MFe5u2qBe2d1SN/5a75nB
	 5kG34sltCsHdUxj4Nc7zWEDiBKXzzFDP3UFwJtHx5rRsJDuz+3WH/7GcejhRdzedfi2Xr
	 /AEQPNjwuZ5bbSNhZvw7gOovq7VdAmRMTS9+VfN7+DkLdQBk8BhPAr6P7oTs1Am0E5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234895;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=f3QrUcxS4EyjtlHUzLUQ4vdo/nzW18mXEV3CibnlcLs=;
	b=Jpc32OE2tXQnHe7hjschBgjt9y6m/BYWrC4qhzNOKSWz9znNlYMTFa9gHo2BFbcSgNiX
	 Xk9nR/5GnnMWbc9j/WrjeBKsCt78k/W28GA5b+8cFMgm3uUDmUUznFR7IVuVqJ70qpYO+
	 VkqfAy30WMkCG24SPSY70ffdIoBgrj+DSbO6mZAt/j3/2Gdeya3ztIYErJk/ZqkrOrz7S
	 cVPpVqOTXVlpjWRHbXFhKZFEr+9LuHRp5+fV+61Fu4I8owRstWtvYO/1jb49v5upMd5L6
	 YYiL6wlh3M22uJNy1LVmQSJnqH2aIwqBim6Fo2RZVFIpeKC1gqslfVfhbQEZmF+KxrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IVblmZvp;
	arc=none smtp.remote-ip=95.215.58.253
Received: from mta1.migadu.com (out-253.mta1.migadu.com [95.215.58.253])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A166C606A327
	for <kvmarm@lists.linux.dev>; Mon, 14 Dec 2026 07:54:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A166C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IVblmZvp
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=f3QrUcxS4EyjtlHUzLUQ4vdo/nzW18mXEV3CibnlcLs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797234892; v=1; x=1797839692;
 b=IVblmZvpvVZiDzlTNBeMeK+NGiBDZLsxnuVKMavU7XSA0nRlM1sS2VmJLvxgwCrXsMj6WVR/
 Pqlu02ILSt3wBbJu2lbZRz4TZOhJIis9+bzG+O8g5g0EKPFdNsT6S9q0n4EuHHRNAaWzP2sRI6Z
 5dvIJLQH0eXPYLLYe5SR5d30=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id ea7fa50f970a709e;
	Mon, 14 Dec 2026 07:54:52 +0000
X-Mizu-Trace-ID: ea7fa50f970a709e
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso8559e87.1
        for <kvmarm@lists.linux.dev>; Sun, 13 Dec 2026 23:54:50 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFss5cZv2ZTN94slAlN0YqOipHnuq5hwqlvr9FFtue+cv6aew2T+jV3wZgE71SlKV+SFgpoAJ8=@lists.linux.dev
X-Gm-Message-State: AB4q+uHCwbsrPYiTbbmkuEw+fTy26h2xpJ8GEDh48HNauaEBt6qQceuE
	ry6h5AahVoqMzVQygbeJNsAiq7z6WOgyzqcSN1/HpilU97o3BScpjWWf0G+6/0BW4beB/O3VIc6
	179sbfa2re/ypUuPK39Ld8vMv1VBscWVhDc+oJZ4r
X-Received: by 2002:a05:6512:308e:b0:5c3:858a:6fcc with SMTP id
 2adb3069b0e04-5c5133957famr107511e87.29.1797234889685; Sun, 13 Dec 2026
 23:54:49 -0800 (PST)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209082612.248647-1-fuad.tabba@linux.dev> <axpsPsUK67f2h7HA@google.com>
 <axx4FRMNEwMseO3Q@willie-the-truck>
In-Reply-To: <axx4FRMNEwMseO3Q@willie-the-truck>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Mon, 14 Dec 2026 07:54:13 +0000
X-Gmail-Original-Message-ID: <CA+EHjTzgWUNkoB3vcqabjLxWmTHqfo2VV7P3mgbvoWkAw0MBfA@mail.gmail.com>
X-Gm-Features: Aa3M54oUIVADluQFfmgMRS2hFpRfn9U01DwuMEqxlr7y6K_JxC8MaRTw75_SOeU
Message-ID: <CA+EHjTzgWUNkoB3vcqabjLxWmTHqfo2VV7P3mgbvoWkAw0MBfA@mail.gmail.com>
Subject: Re: [PATCH] KVM: arm64: Retry a long-term pin of a protected guest
 page on -ENOMEM
To: Will Deacon <will@kernel.org>
Cc: Vincent Donnefort <vdonnefort@google.com>, Marc Zyngier <maz@kernel.org>, 
	Oliver Upton <oupton@kernel.org>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Joey Gouly <joey.gouly@arm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Zenghui Yu <yuzenghui@huawei.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Mark Rutland <mark.rutland@arm.com>, 
	Quentin Perret <qperret@google.com>
Content-Type: text/plain; charset="UTF-8"

On Fri, 11 Dec 2026 at 22:24, Will Deacon <will@kernel.org> wrote:
>
> On Thu, Dec 10, 2026 at 09:09:18AM +0000, Vincent Donnefort wrote:
> > On Wed, Dec 09, 2026 at 08:26:12AM +0000, Fuad Tabba wrote:
> > > KVM resolves a protected VM's stage-2 fault by taking a long-term pin
> > > on the page and donating it to the guest. For a page in CMA or
> > > ZONE_MOVABLE, GUP pins it, finds that it has to migrate the folio, and
> > > drops the pin to do so. However, if another vCPU's pin_user_pages()
> > > holds its pin on the same folio, the migration fails and
> > > pin_user_pages() returns -ENOMEM to the vCPU that was migrating it.
> > > That vCPU's KVM_RUN then fails.
> > >
> > > Rather than return to the guest to take the fault again, which would
> > > repeat for as long as something else holds a reference to the page,
> > > retry the call once under the mmap write lock. Other vCPUs make the call
> > > under the mmap read lock, so they are kept out of pin_user_pages()
> > > during the retry. A second -ENOMEM fails KVM_RUN as before.
> >
> > It feels like we might as well take the write lock directly? The hypervisor
> > abort path is serialized anyway.
>
> Is it? It really shouldn't be, so I'd rather fix that than make it worse.
> Which serialisation are you referring to?
>
> > Alternatively, I am not sure I understand why return -EAGAIN isn't a good
> > solution either?
>
> Yes, I think that's a better fix. If the VMM tries to map pinned memory
> into a protected guest (e.g. Fuad's pipe example), then the vCPU is going
> to stop making progress when it tries to fault it in, but that's on the
> VMM and the system itself is fine.

Ack.
/fuad
