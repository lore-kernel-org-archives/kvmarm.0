Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385359;
	b=bEyAVU2FN2BXYtOnIvABAIPf2S4mGYhzpSGF+oh+KX1XBimF+0dK/mfQvLbW48H8A+FT
	 nye4yUSJImKyBX0hxyN8VCM2TmmE+XntsXqpnq3hdqM0QypLmCSTTqEK6KppUDfyeLsah
	 GsC1d019lYK3oDTazsIMv5Bi352pS3ef9B1JufmaZehXT1gW060BOpIQrKj7Tt/80zgIi
	 d2WbbwOGVDnVrTSTfjeru8d/O/UXgGgcQogrj8c1Ztgwtq7O4ygUkFndIXUhZaydqyDik
	 fY5y2sVZDgQMNKo133XowdmdbnaLbPY9l5/ctKYNDun9eDfApFFzZStZhgmUEzD27Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385359;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=w6T17EY4/v2a0meF++X2rSBodoIMKDQUxWVfvR+F9eY=;
	b=lHAfsS+gsLEIAi/52XDRJX5uSa05rJ8pqZiCbiAFYpzpSuEFmGATYyTMdhC6OV8GJvdz
	 FsFZktZrkqB+c1ywBWG18OFfYXD6ztyH0nL0s/RvWz97m5RGMMeYlM2NfsTdkuN8qRPi5
	 FHCabE69e7KFHomeY90tTzMqy3+fvhv8ZMTveX7B7QTE+z5p44BsHsuEVlVKqc5vNNRtY
	 GVW+SgQe4ON3yngb/nOr0cyIVVlVxVid0+QtvLCUZlWpS8gB8/70F0ra/JlXDhCPD7emX
	 zrnuzGlm11YX/5uNUUx7yjqHzpHhdeVCWilnsvyecSrx7KxUN1hIKDoLezdNqaaD18w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SKs6MF4E;
	arc=none smtp.remote-ip=95.215.58.110
Received: from mta1.migadu.com (out-110.mta1.migadu.com [95.215.58.110])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81A14606A32C
	for <kvmarm@lists.linux.dev>; Fri,  4 Dec 2026 11:55:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81A14606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SKs6MF4E
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=GeTGjX8tWuLSN60WtbShk+a41qFM1jXEsffHeA+0v9A=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796385355; v=1; x=1796990155;
 b=SKs6MF4E+zlYW2rat2lsY+quLHlu8tMe8z9EysBZbUqRz75U0XNO8o6p69z7x25h402MpYG8
 HtibO5lhZLpe1RWF9c9U9PEOdNaD0L8qd2z7FLCVL+0uGgR8TRzfx+WvBsPRyiSl6u0FmrykZr0
 mcGoS5AGYi+qMUr8hz9WGIMw=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 704f6e2a017e20a4;
	Fri, 04 Dec 2026 11:55:55 +0000
X-Mizu-Trace-ID: 704f6e2a017e20a4
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: sashiko-bot@kernel.org
Cc: kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	Oliver Upton <oupton@kernel.org>,
	Marc Zyngier <maz@kernel.org>,
	Fuad Tabba <tabba@google.com>
Subject: Re: [PATCH 2/2] KVM: arm64: selftests: Test PMU counter overflow in vpmu_counter_access
Date: Fri,  4 Dec 2026 11:55:54 +0000
Message-ID: <20261204115554.2926710-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-249654@kernel.org>
References: <20261204104911.2797512-1-fuad.tabba@linux.dev> <20261204104911.2797512-3-fuad.tabba@linux.dev> <sashiko-outbox-249654@kernel.org>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, 04 Dec 2026 11:06:30 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] kvm/arm64: missing CPU pinning in run_overflow_test() breaks
>   big.LITTLE

Known issue, James's patch [1] fixes it.

> - [Low] KVM: arm64: selftests: missing ARMV8_PMU_INCLUDE_EL2 on CHAIN
>   counter

The count is UNPREDICTABLE without it. The fix below (tested) applies on
top of this patch. I'll include it if I respin, or feel free to fold it
in when applying (whichever is easier).

diff --git a/tools/testing/selftests/kvm/arm64/vpmu_counter_access.c b/tools/testing/selftests/kvm/arm64/vpmu_counter_access.c
index 57e2f39863767..7d1cd4acdcb9b 100644
--- a/tools/testing/selftests/kvm/arm64/vpmu_counter_access.c
+++ b/tools/testing/selftests/kvm/arm64/vpmu_counter_access.c
@@ -715,7 +715,7 @@ static void test_chained_counter_overflow(enum overflow_wait wait)
 	int i;
 
 	write_pmevtypern(0, ARMV8_PMU_INCLUDE_EL2 | ARMV8_PMUV3_PERFCTR_CPU_CYCLES);
-	write_pmevtypern(1, ARMV8_PMUV3_PERFCTR_CHAIN);
+	write_pmevtypern(1, ARMV8_PMU_INCLUDE_EL2 | ARMV8_PMUV3_PERFCTR_CHAIN);
 
 	for (i = 0; i < NR_OVERFLOWS; i++) {
 		overflow_stop(CHAIN_LOW | CHAIN_HIGH);

Cheers,
/fuad

[1] https://lore.kernel.org/all/20261125-james-kvm-pin-pmu-test-v1-1-c3ce989233fb@linaro.org/
