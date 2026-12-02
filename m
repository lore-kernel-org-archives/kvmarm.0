Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796172172;
	b=ZYLj8u/FH8dhBiqTVimKDwhPP+INQgX8dTZi37QvjCa9OEKysX7bN97mv5JB882W7T0b
	 HXMXeephMB9HnyrF2EL04oyD4fUKATxJTHtT1EIn7Gu/+RdDVoeULZ87LqRYZ73ICEPpY
	 WRjwNahcR2KSP7phuQyT2583ppQa/yQDZ5kkSzRYHSf7YUCpI0M9ipHfkcrpWvnqbkULI
	 7dUOMfRFaJKFxsOy8yCuOmZgMdjp3zrZQ02nSN6RGQUaV0+0p7N7FpriIrfwbB93zbbQp
	 oI99C0yoSDlD3rBqbOFfcV3SbCnxC7fpWWUgE4J7HozRp/hzNU28nGVLKPQfA8fgnfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796172172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=+qmifNe+whiKhc6SYRCoQg4L89Y6Jn5/ysKe0SVmVCI=;
	b=L8OmClB9jH9TPzsGMAOA7Lsql2cFz9tdi+1Nyru/ShUmcA+t7PP4MNpavDyA8LzQnCxO
	 Z97slnNKtp46uuxYf/3HbMABmyyDo2aVl4rYa+eMsndKebaLRdXX9Xr/i0/gxEW2U90en
	 v3wJ2qt8PNj6Tvo0g+HYH79I8AyJCWq2wYYMukbbBBYyUPLqdlFqrlxfGR7/sXIx+wpUg
	 ErB/pP2jR1MICPFhpx4OELf6KK8j0KP2Wx4PPG/9t5ZHtjFY2yD9QQzkOHkiaWlWRZ6b1
	 I6jvaNP5HPg8hBjabZWvA/q3vdNxDGcXimxOTMp/Dg1A6CVKCmBAjMFmobvgwkRROPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T69mlhOW;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CEC0606A322
	for <kvmarm@lists.linux.dev>; Wed,  2 Dec 2026 00:42:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CEC0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T69mlhOW
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f146d5607aso15145ad.0
        for <kvmarm@lists.linux.dev>; Tue, 01 Dec 2026 16:42:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796172171; x=1796776971; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+qmifNe+whiKhc6SYRCoQg4L89Y6Jn5/ysKe0SVmVCI=;
        b=T69mlhOWuw36v4V3ulc0lGkBqx7ANN/EwhCx5w4cwAWM/FPR6FF9dHKeegWddJ1SgX
         09g1mrCYJmpiurOuVnGUVEiv/OhjO663gvs6ePV+i01M0TIlAowWmguM3d6Nd6N2LaJD
         BaKa8Ph07IMnx4v+YGBaWCRH85myg8PuXGNasFH1w5h+3cPxWFfJOnik2VL82lM3Og3u
         5h+eeWDK1IZ5WpcFVKyPDEvhXyHvmTYz/nixnWpjKC+KMGPAXCxkwF95dXovi7vUmYLo
         94EzixOeFDKVkFp/ixgP+ranDBah9a4M+bPZ7TDybuckZGSxvqDcwsVLOEQ0BkSAFPBs
         fRBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796172171; x=1796776971;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+qmifNe+whiKhc6SYRCoQg4L89Y6Jn5/ysKe0SVmVCI=;
        b=raIXlKxYaOI6sZuHuwxHw5EWz2d1bLhL/qV4jig2un4DA7qwFNEofSZhbuffZQeNM3
         e6lhLLdvf+Gl7c2tGk8/TiSUv666TJOm6P849jYIMDgCmwd5L6uayKsLVACwfCOBYdnI
         JZamUsTgAUu8/oRU7uDmyNtJQEpjvQJ5TczhMcKGZKAsfSGQBpelJM95RXWNXZGJHMrj
         7B1za0NyvnYIl9GTqYtRhHJubPQeOtFELX7fdfT5FDSYXw/rES4BDs9lhBvv/Xg/a5X6
         fAVjaECdrzpEWQ+Bixss4Q9IY3fgFvhvg4KpgLQ+U/0kBTrEnhGy4EAm2KQqSZJF7H/Q
         UoGA==
X-Forwarded-Encrypted: i=1; AL+hErHPD+zoOSCa8NVKDnjnLOypQi7D0Ou8swhAxcRq35KgdrDpRXMB6ZO+yWxoFwpqnlyzlYiL9XM=@lists.linux.dev
X-Gm-Message-State: APuU4Z/O5rJ1FRD4fBmoZWoDujAKx2cxPgEu6eNS7/O8hjhSBqECF0Tc
	azJERRNr6EmWfGn02DWRVTt4EU8KEbNiN8KWGMP+WgCVmi4I82HrT1WXIFgpa5qqSA==
X-Gm-Gg: AZFdTZei2ldJftsV/1Dnqmy0oHH3hJIT9QrtRawXYTgH0ZL9Dsx/ygbKiHSLk1a1v4x
	H648DeZd2/DjiOfChD0PUqChnsvhEPEV4PqgZM3QYKoRIBhXKD2TeSql8AHYQma6H4euX2CtQse
	qTuAdFVIDXm5U2lfGKR8HqvtFqnv69ibX9ujOJ4KRd+JPxK9YAGUuk7TEuQwSbNhnfug/OiekBX
	+heWmynd7Iwtll3p+LkLkvS+WZ2IGJcOWNQ32RZDCQRY3efuRlBLSDQMFMflTMJkWOI98/FffHx
	Sv4GCBtWMY6+4zD00lX4OmyEeeJp8P5R1RU8dmc9jaAqGHV9A5zJRHz8+DM72NXIS/NLaLS0ES2
	2hmZXbnLIHTMyH8f0KxZk52yG5x+4QiVNM9SYMYeKfx4xKMQMd67+JgsnsRHq90BzDMb8vHKvSe
	cY+y1kqwbRTFuFx8O1gG6kjrUvlKbWRJroK0NGUFy6QGlWCcvhqlEBRvK21xvuBqp8xbDlihG74
	Nn3wDqQAkUEAQeFxLWGu0/WsKgMVwq9UJURDlK+QXogYinIBNb3/MRu+AGMCo/3Sba8H7r7fHTi
	Ki0q3ZkTrAy2sd6Rir0e4VsNOyVgaCc6n+BBoa0mvvQKFy/rZSzXI3mYcK+1+ZQ9DibGNh0zAny
	qwKkEwk0ZWW3LU1vMbH8P
X-Received: by 2002:a17:902:f705:b0:2e9:5a0b:9f3 with SMTP id d9443c01a7336-2f179e87feamr536635ad.7.1796172170958;
        Tue, 01 Dec 2026 16:42:50 -0800 (PST)
Received: from google.com (25.75.145.34.bc.googleusercontent.com. [34.145.75.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d06ee37sm19897733a12.28.2026.12.01.16.42.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 16:42:49 -0800 (PST)
Date: Wed, 2 Dec 2026 00:42:47 +0000
From: Samiullah Khawaja <skhawaja@google.com>
To: Tarun Sahu <tarunsahu@google.com>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Mike Rapoport <rppt@kernel.org>, robin.murphy@arm.com, maz@kernel.org, will@kernel.org, 
	David Matlack <dmatlack@google.com>, Alexander Graf <graf@amazon.com>, seanjc@google.com, 
	jgg@nvidia.com, loganodell@google.com, arnd@arndb.de, dwmw2@infradead.org, 
	baolu.lu@linux.intel.com, Bjorn Helgaas <bhelgaas@google.com>, oupton@kernel.org, 
	alex@shazbot.org, gle.com@google.com, pbonzini@redhat.com, 
	Andrew Morton <akpm@linux-foundation.org>, kevin.tian@intel.com, joro@8bytes.org, kvmarm@lists.linux.dev, 
	linux-pci@vger.kernel.org, Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org, 
	kvm@vger.kernel.org, iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	sagis@google.com, linux-arch@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 05/19] kho: Add feature header for fine-grained ABI
 compatibility
Message-ID: <aw9YIAbHd9zpuRKM@google.com>
References: <20261110050202.529473-1-tarunsahu@google.com>
 <20261110050202.529473-6-tarunsahu@google.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <20261110050202.529473-6-tarunsahu@google.com>

On Tue, Nov 10, 2026 at 05:01:48AM +0000, Tarun Sahu wrote:
>Serialized structures in KHO and Live Update Orchestrator currently rely
>on whole-structure compatibility strings or monolithic version fields to
>validate handed-over state across kexec. Any change to a serialized
>structure, even an optional additive field, requires bumping the
>compatibility string or version number and breaks live update between
>adjacent kernels.
>
>Introduce a generic feature header (struct kho_ser_hdr) for serialized
>binary structures in include/linux/kho/abi/feature.h. Each subsystem
>groups the fields of its serialized structure under feature indices,
>starting with index 0 for base fields. When a subsystem adds a new
>capability, it appends new fields to the end of its payload structure
>under a new feature index. Retired fields are kept in place so existing
>field offsets never shift; if the type or format of a field needs to
>change, the existing field and feature are kept intact until retired and
>a new feature index with an appended field of the new type is added.
>Only when a change requires a complete break in the serialized layout or
>semantics that feature flags cannot handle, a new handler or format can
>be introduced with an incremented version number.
>
>Each feature belongs to either a required feature space or an optional
>feature space. Both spaces are numbered independently starting from 0.
>In the serialized header, required features occupy the first nr_required
>bits, followed immediately by nr_optional bits for optional features:
>
>  struct kho_ser_hdr {
>          __u32 size;
>          __u16 nr_required;
>          __u16 nr_optional;
>          __aligned_u64 flags[];
>  };
>
>A set bit indicates that the feature is present in the payload. The
>truth table for deserialization:
>
>  Source bit       Target            Action
>  Not set          -                 Accept: feature absent
>  Optional set     unknown or known  Accept: ignore or use the data

A real world example would be really helpful to understand this. What
does optional mean here? If the bit is unknown to the next kernel, how
does it decided to ignore it.

Thanks,
Sami
