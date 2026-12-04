Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381360;
	b=N3defmrFvPWKyUBWu7g6ZbRoUK9yUVm2+F+ufw2MP9Q5yyq1dlHA+hUJhwwiyH9kC0AL
	 aoCAA1KR2Z7gBaswNYaXWLn5a9f+mzuYAjROVwv8U02df3Ls3LoN729iok5oGOH4rUkbI
	 H8eMc68T1+vC4i+AlkKAB+jNTkd4WFpy6cpWKU2IERunyUkahndE0D70E7CFdqYIb7wS+
	 qsmlHa8OjJyC7gNxIHNEcv9uXyxGVNzKkWJAVGrSRUNJwItRIRdWm0ZXt0z5gvjCMExpM
	 4jdVUvGaXTSYRJ34IyheNgWMWhuk9XNX6m9Qqk5KSppHuOG7VDu5TOko2Z19HC2UPcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381360;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=q0n75DOSMSzUZmURDmSXgeeMi+N5neriIhCY8HAAulQ=;
	b=Z7ISIzzFgIDZlPrGhboXv9B0sBDkN2SMqoqVUITCYgj/aX9WlbLfqmb5CFUDZa3ZXPYD
	 2g5OTdcJ8s7R3U5aFt9T/uo0AD8LAtCTvFKC+D9aBFUfl5ufS+2atrskMfh0VYR6he3Jx
	 gIAVyavF3RPovpD9KECgbOhI2xrP6JAto0Voa+FxiFHpe6rD+VCJ3WlAgJnoitWhlPQv6
	 Q6Y/4cIOIDMmoycRnSDChKRcjT6HeDMM25QgYPfYFaeIaNO14YRNkOmBMI8VrniqH8+WD
	 0z8N/DpEv10tyD/AKGQ+jHXejmrff4M+11cLTkCiSVsNO8s8TkuC0t2CwL0Fim+R5zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tbeUxGiS;
	arc=none smtp.remote-ip=95.215.58.68
Received: from mta1.migadu.com (out-68.mta1.migadu.com [95.215.58.68])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 703B9606A33D
	for <kvmarm@lists.linux.dev>; Fri,  4 Dec 2026 10:49:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 703B9606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tbeUxGiS
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=DiU30XldxAlntVbIIeFJ+OmbxiJQ/0BVsmmfGhohUik=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796381356; v=1; x=1796986156;
 b=tbeUxGiSO437IPo+otw3FxVxqrfWpJlXYovbgIrtBKwrqLLCgzRmuppDl3fCb0bAP4XNpLaK
 DYIpllWdu1o22XypyZFBXc+LkywVXtH0ZbO8YZsDaepxcpXREs2ofMFglsL6jAUcRVBxrSI1Vi4
 7Mz9bEuBcEINJvPrPFfg5AQg=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id bec7d48b4780af29;
	Fri, 04 Dec 2026 10:49:16 +0000
X-Mizu-Trace-ID: bec7d48b4780af29
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	James Clark <james.clark@linaro.org>,
	Fuad Tabba <tabba@google.com>
Subject: [PATCH 0/2] KVM: arm64: Fix PMU counter overflows for non-protected guests in pKVM
Date: Fri,  4 Dec 2026 10:49:09 +0000
Message-ID: <20261204104911.2797512-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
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

Hi folks,

A non-protected guest in pKVM loses PMU counter overflows. When a
counter overflows, the host sets the counter's bit in its copy of
PMOVSSET_EL0, and the next lazy state sync overwrites that copy with the
hyp vCPU's stale one. The guest then takes no overflow interrupt, or
takes it with the overflow bit clear. Patch 1 leaves the PMU registers
out of the sync.

I went through the other writes the host makes without first syncing
the guest's state, and they only touch the timer registers, which the
sync already skips.

Patch 2 adds a test case for counter overflow to vpmu_counter_access,
which fails in pKVM without the fix and passes with it in pKVM, nVHE,
VHE and NV. On a host with more than one PMU type, the test needs
James's fix [1].

Based on Linux 7.4-rc5 (fe6ff8d5d675c; also applies to kvmarm/fixes
012e4bc01e339).

Cheers,
/fuad

[1] https://lore.kernel.org/all/20261125-james-kvm-pin-pmu-test-v1-1-c3ce989233fb@linaro.org/

Fuad Tabba (2):
  KVM: arm64: Don't copy the PMU registers between the host and hyp vCPU
  KVM: arm64: selftests: Test PMU counter overflow in
    vpmu_counter_access

 arch/arm64/kvm/hyp/nvhe/hyp-main.c            |  12 +-
 .../selftests/kvm/arm64/vpmu_counter_access.c | 214 +++++++++++++++++-
 2 files changed, 224 insertions(+), 2 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.47.3

