Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796084215;
	b=5s/silKYaVRkCUAnSbvWq2IWsPaqEZIJp15f28RN4Q1nV2O2EWTOrgle38CymsYNmjJ+
	 deI8SRYEw4IRLfUXPWyWNVLX97r2Nqza9lB+233V6h89lwmH9pxjnHey33270tljlSwUI
	 2o+jc+r1MkGItHq+agQcg8y/3mXCjiM0Phj8yiRYhnFw7MyHUMM1TJmIudIQ9gm5GeIPl
	 tpGhXpL8PAZurOXrN41pc3OJFIl834v6iJtCwQxvCAVjCHUQYexkSoyXT5jWeIMDjslF+
	 d8e0kxojiw9/dhS1mlolhrKnEs8LqyHbrYfydAXbUkT7DRXrqZom4CbQn0QTOQHTfOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796084215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=y1l+NmmhA95HJM7wTiyC4E1skCgkqpTRzPQduzA0goc=;
	b=MRGODhCdTQLz23f6+d/RZcWw+2FBrpPtgGRsuITjVECypyHE+qNXHtsve2/hYoh29Qc+
	 HXyZfqUG6pLFnaYw4wzkvTszyQHtEWWlhLMrAxg1TxNbwSmD7Kdo0x2BsaRyS9T4pFVFe
	 21OlCVqBfrXSSPykc+89htMOLT446RGpw2ak4zAJdR4NYoYMKAK3D2nohqDFnVOYHTJJu
	 8AebSWueWaJDk9euwAccz5Rhb32nXsItJJ1mrAg7FpSYKdN+CmJ8CDRdQjVZdpB9+w1Oa
	 298pIpZeD/LV0gsqwWZA2mRn6wbHozOPYymHCC44prrrpIsM5PNlFNS9ksijOBI3bYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TxwMj0qy;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29AD0606A325
	for <kvmarm@lists.linux.dev>; Tue,  1 Dec 2026 00:16:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29AD0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TxwMj0qy
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-5735cd94235so9481845b6e.0
        for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 16:16:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796084213; x=1796689013; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y1l+NmmhA95HJM7wTiyC4E1skCgkqpTRzPQduzA0goc=;
        b=TxwMj0qyLofFZ7OGlkPC8/t8XzpnCklnrdSlV+2+gZBDp9fpVq8tDtH8pjfnTdbkE9
         8vi9P6dsd1pyNdR6r8YpxzZs/EZjXDp4nJy5j5HSnFyWEoxlFNpqKC6BZmdplE35RPe4
         guNi1HV4pHHJSmBe9aIJt/9ju3hjxycny+s1A8dp1gmiGUTXcS7iu2B7BBoPAq/rXzrb
         TbhppZjy/elBlKSCFE9urCJ3cSideoWdcXe/drAfgv8LtW+/fJkrcgCO3aElXmp/q4xZ
         Y22F+gIwxbB7g38seBYRojVJQdUhjaCzDOnlnWPvpAQuIud8blfi4uOhptfTm+hR2TSc
         jC5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796084213; x=1796689013;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y1l+NmmhA95HJM7wTiyC4E1skCgkqpTRzPQduzA0goc=;
        b=bkqZ7gHqRBKsCwPxLxYIAjeTB8mC2/qiwGx1MVuIkSVAb98cCZrUdLf9wOMCSbCxvB
         qE5mAM0E0sEUzKKxJtlhyQjnowzIvoNLz5MKG6h7OOrxVeGb8iKbvKUFmmCxLJ1005DS
         ScIPox2l5XbiEETO9TyFPDmcplZvxp5U4Z7WaCaP/KJsfN9BLhqVQXNkMIAdLGzYOztA
         Yk56QCbFlwKcrwJyJLmXzcRVQMfuAALTF4EDaD4Tna7GWkoU6djU9Qet6uFu3yVSUGsQ
         Fs3XaoETbYzQP2ERptd9f2dQoWU7PYcm9UiPBjxDgK4pi4zy2ZbyR7rsAXwAwrqViLtq
         m75A==
X-Forwarded-Encrypted: i=1; AL+hErFBlVdPfug4mvPH+vmcMJrD7RbeP+s+rsl3iOyFSeG+XmbCxAAZudRqg0z+rzOVTv8YGdlvn9Y=@lists.linux.dev
X-Gm-Message-State: APuU4Z9cq6w8YDrLcZG0r1MLGCXflogINBOrpEqY0rOIzt46LaIQm+FE
	xLJHAgcjTvTdl1iEOORyNGEd2HwiOMCY2ImB10T9lTiBh2YtScHDfph1sXTIeVyFtLV2Bb7begg
	hHc6fZLaL8NJrh8QGz95Umxz5AQ==
X-Received: from iocow4-n2.prod.google.com ([2002:a05:6602:c5c4:20b0:9c4:bd6e:a838])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:151f:b0:576:b73b:f273 with SMTP id 5614622812f47-57a0a404fcfmr36448512b6e.21.1796084212742;
 Mon, 30 Nov 2026 16:16:52 -0800 (PST)
Date: Tue,  1 Dec 2026 00:16:01 +0000
In-Reply-To: <6a874faa-04d0-4c8f-aa23-2a80fa1fa379@linaro.org>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261119185215.632334-1-coltonlewis@google.com> <6a874faa-04d0-4c8f-aa23-2a80fa1fa379@linaro.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201001651.930488-1-coltonlewis@google.com>
Subject: Re: [PATCH v10 00/33] ARM64 PMU Partitioning
From: Colton Lewis <coltonlewis@google.com>
To: James Clark <james.clark@linaro.org>
Cc: Colton Lewis <coltonlewis@google.com>, Marc Zyngier <maz@kernel.org>, 
	Oliver Upton <oupton@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Russell King <linux@armlinux.org.uk>, 
	Jonathan Corbet <corbet@lwn.net>, Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Alexandru Elisei <alexandru.elisei@arm.com>, 
	Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

James Clark <james.clark@linaro.org> writes:

> Tested-by: James Clark <james.clark@linaro.org>
>
> Re-tested some of the old bugs and ran the Perf tests on a partitioned
> guest on Orion O6 and N1SDP boards. Also tested some basic Perf commands
> in a nested guest using your QEMU patches on the FVP.
>
> Had a quick scan through the patches and LGTM. I'm impressed you managed
> to get the sashiko comments down to just one for such a big patchset.

Thanks for the testing and the compliment James!
