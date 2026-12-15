Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366588;
	b=DDByQOdaV6dKfo9aktkxDTEG1HUWJpm49rEUATHQ4JpwhmGm26fb7tFvtpBTd4Sut6FN
	 gTaoEd+Y3HTLUswD87+d6Y2J6W6jrNPLsLS4POn9e6ZiyKVoGzJyYjGisYuquoA1/Z6oP
	 rlopaVMHt9hxMoY8qAFhEzjQHHHZmjB6+rXfh0O7+7iqGKcV1HaUiWTW9XCgQTfYvJJj6
	 eEBnc13aXjRMSdljoz2LPdLU+Trb9uSWvut3q6h74lZlypI0C4Bgx1fXS9PR04KBxIH6z
	 5OipbuB451JZ76eup45JN7DPk0Kvw+sosD2qQwzfjISxhV8Kuon5rAl/+Zbu1HV4bsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=C6ryLzVlIFmItJGFS6PZm0bTdqpMfDhb1YAQvqyGikE=;
	b=fO6xdFskXQ/AK5Ftk/JKbXkckf4Bfci/+EcJPTROiMILkR21ZxRec+0IQQh8FVXrvb33
	 oD5tujMbxtDN87dSXHBuu9iFTIj5GqM9nay14EVvWBmXsf6zgMKEVjC1MrJNFcR2uIfk5
	 zvlbDBPsXklyYvgcVkFjoDnnSZd/Y7Aa3bi5utPhv4TolQdFoLzlH5Knaje8Ho2Rq0N4M
	 WpHsAdKbeSgFxNoBoUpl0Hr8enzW7Woly5jC0yvl5+umH2gA1Zwqn5IdKyXQPPOyf6u04
	 a8Eda3OIQ1mS3NAwgx5qZ2oZi0dJ0Kp13MNkBpTTu+yZsqeBQlCR51QZ+8gPQh3dKjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=N3ahP+Th;
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FAB3606A31D
	for <kvmarm@lists.linux.dev>; Tue, 15 Dec 2026 20:29:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FAB3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=N3ahP+Th
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71df9c43302so1317149eaf.1
        for <kvmarm@lists.linux.dev>; Tue, 15 Dec 2026 12:29:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797366587; x=1797971387; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C6ryLzVlIFmItJGFS6PZm0bTdqpMfDhb1YAQvqyGikE=;
        b=N3ahP+ThBOZyxP8YNkTGNJUNNXJdp27qI+XN+q3Y6FXSL50UtC8VYvwt7gBYt60ZFN
         +rbYghTofo820t6V59ruHGDFLNZjtOOp/g2QNL4PRcq9l9f9ctXGCpFzfUgvJ7fSV3xj
         kw3uXEQi/kxkBfxJ5pes1+mHdXj98Y/90VsbWiphYxgrGKPygsoOCKyAEMzcfTyMHYhH
         KSHxaZWkzf4vQ/g8/qAadPsICf9gbzNzV8FB0i51Z3xigY4w1OMkmAaReoWtcSGvaoTW
         ifXmFNHKurG+LONM5kBUVSeL8PJwYvvyYkDXniTNDdwbInOc/ueccMPeAvre2FCDyyK/
         x6/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366587; x=1797971387;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C6ryLzVlIFmItJGFS6PZm0bTdqpMfDhb1YAQvqyGikE=;
        b=vTbIGRkXJjuDPL8m2dUl8tQqOJthyJCsWEH1aIC+7tZ2Gf9Xs8SxUoerDzwTVhqGC+
         7BU2bzDOMp3ZoaoVCpVaUttoUJMZ/b4qNNPIi/+a1J+BNT2LiaMoWSJKrHqV9s3H5iyU
         1eR4LBs2vMQr3jaocfua2t414o3PkXjR6QEuzcSTxABLADpQjNJXVt5W8r8cyT5m8TRq
         P8ObiAPe9a+e8PLiSGdlTVwlrvZaasef0xNNcu9+yICAf1HphUs6uTETZ4fwf+kFY5Nr
         yOe/PrjR28gvYAZm3J3txy9jeUr5muh9E46a4jcYjLLthRqbgLwp2Vr3MBqpXx/Qek52
         kUpg==
X-Forwarded-Encrypted: i=1; AL+hErF8/bzqNUE+m7DNhaBuKGogWJ5AYwsS+27K3zMo0YR/LsCZW6VFdIp50g2U1rYlt9Y/2lXdbhc=@lists.linux.dev
X-Gm-Message-State: AB4q+uEmmIGQdJojcigkCew6M3z3BtrieUi4pgq3oq4MBhzls2msOcvE
	dFmmePCvGu7ukSbfTNz6M2Fldm4Eq1tSualZdPjdxFUxjVJTBcXMB3R1eLp2uRKRZZelnyz6NiN
	YPILGlgcbq5xi2/6khRqdUVtiQA==
X-Received: from ioit15-n2.prod.google.com ([2002:a05:6602:89cf:20b0:9eb:369f:34e7])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:2204:b0:6dc:7513:c06d with SMTP id 006d021491bc7-71dbae69803mr2634668eaf.50.1797366587074;
 Tue, 15 Dec 2026 12:29:47 -0800 (PST)
Date: Tue, 15 Dec 2026 20:29:46 +0000
In-Reply-To: <86cxr3ufm8.wl-maz@kernel.org>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261214231716.2552730-1-coltonlewis@google.com> <86cxr3ufm8.wl-maz@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215202946.2364608-1-coltonlewis@google.com>
Subject: Re: [PATCH] KVM: arm64: nv: Use FEAT_PAuth2 XOR semantics in kvm_auth_eretax()
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>
Cc: Oliver Upton <oupton@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Marc Zyngier <maz@kernel.org> writes:

> The architecture doesn't know what a kernel address is. I can run my
> kernel from TTBR0 if I so decide (and some do).

Fair point. I will reword the commit message to refer to addresses with
VA[55] == 1 instead.

> Please give an example. Please quote the existing pseudocode, and show
> that what is implemented doesn't match what is required.

I will quote the Auth() pseudocode and add a worked example.

> It needs to be. I've seen enough bugs in QEMU to not trust it. And to
> test it we need a selftest that compares an ERETAx at EL1 with one at
> EL2, both passing and failing.

I will test on bare-metal hardware and include a selftest.

> Is that deviation from the pseudocode comment still accurate?

No, I'll drop that comment.
