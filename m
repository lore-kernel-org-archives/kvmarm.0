Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240670;
	b=ZrFFAwvc8nsflLdA00c0PjcuFONvFj6CwDVl5tZLpVWLokmqoqZk5wPGnZ05cguBfMtz
	 k8JKTrQ6fy4j3RCat32+DbOEqpnpso71j8X1qsdXwdlshSd6MhLz2MUjw/TNVjtsRiISY
	 Z330aeOJFnhQYhkySt8jj2f7qtOLMHpJh6L4NowV/9ysVFl59AyHZG7OsY7hSTkKZfXZc
	 TrEDJtopDHoG1GkxUGc/8gvYclex2el54i8kHF1hZ+FJ6Bm8wwEdrwoNgWKokwwKjrHHB
	 dEzoOf6KCVr4WABBxuAMJs3snawKXX3bv7RBIApxgtyZ/gx2SPqU3Ix48O19ds6sEdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=dYh+bXgZSQTrRYlgwz6pdrBrPY4yTplaAqk8gdMZvwo=;
	b=spia4jTN0jCG0fnlcIvvVVK7l9fruDKx/1MpRiNyyuJHJSke98/9I/+Oz9saBC7NetPw
	 oh/CnyYfbWY5dxQJps0QcoOoNFnin4GLRi1xL/xz4LHVEHAj8iAQaV9hL+qJpIeVqtSbx
	 9pekSvAE1d5oSshByyTGyaKm+tq7iTb4aS2/icha2vpZFdw2E64pLohgS+CD+Utu2tKXm
	 lu8yBM93NJfeFSYBrOuwSdjy6qy+JojutJgyXrjXn+8lcyO3q0hnt16WY3UT0UWmmz+Tl
	 2zHxCi5D1/bXS/XEbf/5Ym5vhnsfN4fnoE786Xf9QM6Tp6bCoQowY9aFU0uZv21FLdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IJ1N1FN+;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26597606A68C
	for <kvmarm@lists.linux.dev>; Mon, 14 Dec 2026 09:31:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26597606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IJ1N1FN+
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso1719381f8f.2
        for <kvmarm@lists.linux.dev>; Mon, 14 Dec 2026 01:31:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797240668; x=1797845468; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dYh+bXgZSQTrRYlgwz6pdrBrPY4yTplaAqk8gdMZvwo=;
        b=IJ1N1FN+JqZJT1BcLujVaiy+7yDe6VXcsiKxJ7dBiXmdhBagRAiUzCeyhohK9eSP+Q
         csBOLIAFMlQorpQ3UhrTCpGU8clTMhA+DuTPkr9mRjjlih5IqE+z+xkqhX164J78GqUa
         OwwVNITKTgIZd27exBefaXw01SW3gBAzOuJQaOdbAQpo/AUB1FmRNuqaDfA/bSm7+3L4
         07+vNz1AMes9lkcOdCam0YqCYdph4K1h1NSFkL+UQtag3j1x+zlcR/DuhcGf9QX34CTX
         sAju5F0pQtJUZmTcXjPlJJIkxQkHzmnmNlkVqc4AeZBYsm7ewl3RH9aetIOvxWIbeqwY
         pCOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797240668; x=1797845468;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dYh+bXgZSQTrRYlgwz6pdrBrPY4yTplaAqk8gdMZvwo=;
        b=WoLPEKMWn3zK02Wfs19l/iEVP8PI/rDVfYAeE2m0F5BEsBQEwmMKy6HdSq/xg66puu
         RpTrfzRW8OVhAnCUwTPjKG/CJQjPijvsP3ijiFQe2e17Q9uIeT2cVLwqzPPoZaD5zoLx
         IPuVRjRCkHkk0gbZKaTx6bmSoyN0eusW6B4/wCGb/ZrNlPKoic9DoD07lwKcTP5enFPc
         KVOIyZtJTvUKKlKFmrmZWGkC9MEx4kkoHfFQVvuNtJZEnDNCT68AQXsuw8HIqwYvR+Ob
         91ZL/obwKguUZwd1G5xNfT7/PqlOb9W6r8UbxDuJvDQMzBFNdaeC40R4jodLZ3D6oM58
         +AAA==
X-Forwarded-Encrypted: i=1; AL+hErHGV96N0xLxxzkXuVabAxpjkGVFVOKxf3LA7RZNmBGPggUlcUyiC0GKQJh66B0JbCp7AuI6Js8=@lists.linux.dev
X-Gm-Message-State: AB4q+uElY1YE9Put1YwbShA99GFvL79kRg2SIf9HSUFj4Rx/7n4I8A2B
	+1xTdm17ojbBF44I7OOFvVnvGoh7JjkrtHhEJcWfRjdWkOm5+4BN1FtJgdzLBn4leA==
X-Gm-Gg: AZFdTZef+u9h9QAnrpNh+wrb3eLGLMTB3hQVJvqSb882eQHWYCpK/5iz/Xb8bTsJQvS
	qiYVr65JwZ0gRQhX4qQ/GC5yfNX2DlL9EhACQCjcMTqBK7yOyls89/oDOFicOI4+fCTTEM3JbI4
	JAw94R7aNUwOkyt96ay5h9yUbcvZTL3Xirn0uFeA7vIqpOdi846sKJAvppx0e7mzy5G+wPybJ2O
	APiqhOfBG43IP280FqzLClyOtCw7Ih/AXZlDzRnjEx1wbDZMAts2vN3wkJCwRC4vMB01iFvUu2O
	HKOsefQISoNCmNTNjlIicBr4JADgMU7Znc/Ubb/kOZPdlCEVjzBNlfVu5uoBHVNuXAwKiFZtfTF
	jduX9vzGkCDvedVHCwqcv7Uo0tTnHNv4qgHU82giSMILc6xyM1n1TmGz6ij6+dT6QgxK6xcT+BU
	GximH2/RFxRRJUHXZh03VWKDoyz5YBM6PN1ODEQYIDxbo3JI8JdENi8CuidAP7JaZpKl0wvyspK
	cMW8KlBRN1fKR1fWsPw5n4ycTpWCq4/3Qo2guDmD24CUYj9OZKTICbmK+hwRGq5ycHPKLIsRN2K
	2p8afGr6abCKXlRIPPR5BJRU3hmmO8C7w9x7L7Ohxd9qjNe5uY66OSbCralGnaO7v9dLjShywZO
	o9nYVVGXETVZyGI9acpPg53wHgIFZbixGAPv1r3KnSwE=
X-Received: by 2002:a05:6000:2506:b0:4e5:5137:a620 with SMTP id ffacd0b85a97d-4e55137a795mr10179223f8f.19.1797240661387;
        Mon, 14 Dec 2026 01:31:01 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c209221sm8203724f8f.13.2026.12.14.01.30.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 01:30:59 -0800 (PST)
Date: Mon, 14 Dec 2026 09:30:55 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Will Deacon <will@kernel.org>, Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>, kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Quentin Perret <qperret@google.com>
Subject: Re: [PATCH] KVM: arm64: Retry a long-term pin of a protected guest
 page on -ENOMEM
Message-ID: <ax-3T4S_yZ1cfld9@google.com>
References: <20261209082612.248647-1-fuad.tabba@linux.dev>
 <axpsPsUK67f2h7HA@google.com>
 <axx4FRMNEwMseO3Q@willie-the-truck>
 <CA+EHjTzgWUNkoB3vcqabjLxWmTHqfo2VV7P3mgbvoWkAw0MBfA@mail.gmail.com>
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
In-Reply-To: <CA+EHjTzgWUNkoB3vcqabjLxWmTHqfo2VV7P3mgbvoWkAw0MBfA@mail.gmail.com>

On Mon, Dec 14, 2026 at 07:54:13AM +0000, Fuad Tabba wrote:
> On Fri, 11 Dec 2026 at 22:24, Will Deacon <will@kernel.org> wrote:
> >
> > On Thu, Dec 10, 2026 at 09:09:18AM +0000, Vincent Donnefort wrote:
> > > On Wed, Dec 09, 2026 at 08:26:12AM +0000, Fuad Tabba wrote:
> > > > KVM resolves a protected VM's stage-2 fault by taking a long-term pin
> > > > on the page and donating it to the guest. For a page in CMA or
> > > > ZONE_MOVABLE, GUP pins it, finds that it has to migrate the folio, and
> > > > drops the pin to do so. However, if another vCPU's pin_user_pages()
> > > > holds its pin on the same folio, the migration fails and
> > > > pin_user_pages() returns -ENOMEM to the vCPU that was migrating it.
> > > > That vCPU's KVM_RUN then fails.
> > > >
> > > > Rather than return to the guest to take the fault again, which would
> > > > repeat for as long as something else holds a reference to the page,
> > > > retry the call once under the mmap write lock. Other vCPUs make the call
> > > > under the mmap read lock, so they are kept out of pin_user_pages()
> > > > during the retry. A second -ENOMEM fails KVM_RUN as before.
> > >
> > > It feels like we might as well take the write lock directly? The hypervisor
> > > abort path is serialized anyway.
> >
> > Is it? It really shouldn't be, so I'd rather fix that than make it worse.
> > Which serialisation are you referring to?

  mmu_lock
    host_lock_component
       guest_lock_component

That's why I am not sure the read_lock before really changes anything.

> >
> > > Alternatively, I am not sure I understand why return -EAGAIN isn't a good
> > > solution either?
> >
> > Yes, I think that's a better fix. If the VMM tries to map pinned memory
> > into a protected guest (e.g. Fuad's pipe example), then the vCPU is going
> > to stop making progress when it tries to fault it in, but that's on the
> > VMM and the system itself is fine.

I understood from a previous email that this problem could occur with thigs
outside of the VMM control. But now I realised that wouldn't make sense really
since the lock is current->mm.

-- 
Vincent
> 
> Ack.
> /fuad
