Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441471;
	b=X5qrEuL+kRQ4W9GWXdNghs3Mly5gTIgKJJb+AnM1D6MiOQ3COzZrD9zYBUwhl0EhMSYA
	 4p06A1kmg5rRbfTCXpgpW72RP5RwlsVLI/FdTkHz18aWNyeKrsLFP0pDmJ5Opc1/vrAdj
	 wbVptJNvRn0rsYCU4YAKw6aK1Llq7zBp/78Pj3JE8nLXY0riY4oKZllt7ct2+XzH2k04R
	 fVi4GGbEnAEsSn3iFLHqwOmCq70V2uel4ClDmxMyrU8obURDmAmJWGTl9b4XIHq6yZiIX
	 N5CDrHeSRNBwmHtprSzUjCggtxKKaMMwgYxs6ys07sM9DfvQ7sIrvsdknKITOA59PpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lirNeBgiCikOitB5KEcA26/5eXTS2Eq9HkrUFHmqk4s=;
	b=Vy1hAdH/F5RKCJOBdFWPgp6uQFZ04HMBoSuWiokvOOCuZs0AXybI9NlgHLwLUhcfjy2r
	 ffI24Vek5QMVVMWTJLnFsEhcybN+bOUBPn+DNZsKfoStJSuvF2BGKtFK9SmXCA4MFURYK
	 qJeJ1UuoVCCoU+e3+PBjEvRe6BiGTY1MmiT10JBajl2/bazSBHUg8sXha6EN6h//u7Wh5
	 dRVkZcY+zQleGlo2Vvgc1oUX912+5dzhuob1qMQ5xB9tnDDUyEnNPWZRwFfic+HlgHlAR
	 DOnu9bJ5mGra9k9sUd+4WO0fx2a7p8xYfM7IJYK5CIP5GDBs05NgjsZKtMI8voSj5Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=adc3aoJc;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03996606A31F
	for <kvmarm@lists.linux.dev>; Mon, 28 Dec 2026 07:04:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03996606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=adc3aoJc
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so25953325e9.1
        for <kvmarm@lists.linux.dev>; Sun, 27 Dec 2026 23:04:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798441469; x=1799046269; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lirNeBgiCikOitB5KEcA26/5eXTS2Eq9HkrUFHmqk4s=;
        b=adc3aoJcSneXoFMz+VOvIbDsOg47RtVXHhxu8N+i96+3KEfYMqC/aKpEVSKUFhy1Ar
         N0xaNJr9ULyIupUHZd2iKYKGgR/AwZ9VnD8ZhNOUEUn5JA/uVffgRjhmJftRKyjO9uSf
         ga9Sc/Xbcvnra8QOXpUkJVuYXO9eK2eJrmy3DcsdkF2iirtPTuoh1Y5ebt5+4cgQasoZ
         wY+xjX4QPUTq44zxXIzb81x4Isy7d1K0Ye+QCYuK00vczK57aRtdtrJPq1xB/Mdl4DRF
         Ch+A6pmQR/zWKHwsfbUI1i0f8jvzysdGoQ/aEQ0WFpift+o8zLz1K4MEuQjmtB5BB/ey
         fIsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798441469; x=1799046269;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lirNeBgiCikOitB5KEcA26/5eXTS2Eq9HkrUFHmqk4s=;
        b=vlS+0KhzbRWIiUc/Pd2ny86301UbgfmPlSQ5W6Wl3RJa7fhQVUkUwf7ESMFLOrmiiq
         UboZcRzUZeqBCY5A4Wcf1/BEp1OPjtMhgg9ubtyf+6uZkgm3ihCfi6oZ3+E+BwvBV0Ed
         TSc3zVWTcKJaVxphh1pnWA3odK2SghIFKWKZfZ/Zvr+WezjOo/Ag6d0qDzibYL/J4AjK
         ZeJ67sT8J8DWVX4P8vl91y2ZzM8gSVbpsJ8F0foGJ8K36iaRoBaaIGRM/zOBiXVLpWmU
         gWKkfFf0aoQIy9knWj+mX07JUvOfZaiwB3MM9W6EvpAD+uGGKaQL6gq4HxUsP/hHIw7e
         7jYQ==
X-Forwarded-Encrypted: i=1; AL+hErElbBb9PUBthcyvwXTFZhOfJ/z2AmV984LUP5jmC7r/UZoPNJHxQul8tDsqXXoVr+xV9bEEigg=@lists.linux.dev
X-Gm-Message-State: AB4q+uEtKEzU7003lfuboSwEsvqMhYLNWxqU0Wx8TDPhS7RV1UpG5JEp
	kHTi8ffbavToFNhCku590C6MSMBGFTit61p3Jbe4ZTAyB4KKGHYh+7E/
X-Gm-Gg: AZFdTZf2OYLJxrAX8/AYV7UiOFvTacF1Ze4o6VGhk1PMZlPnFFU/iZRfoXx9X1Q4Iau
	GGVBhLwTg4Q11IqII5bZ24DXyChLkcWVa9WbovrZ2B5Yo/IVtZBYmw1FfZRT93NlF5+4XRuo7Zd
	KL3guCaCcy9MHmlxXA9yYi+L6FGR6p9CLNeSw3a4+IpkCXWNzfr2wzFXXg3bUdTRbNvnaeBGpnX
	Qd+vixwNvfalwJDwCYn+WTBo6nekSjbG+UMQsiy7RSVjStbjGbe8k6ksEjtuWyCkHSxA5kAQRR1
	s7YV/R5WcDS+4xtMSQo0QQ0cIOLqSpxEfDVKI/mnqqxOBE2y+Jwnnut6yljwdGVGf1Dw36LhvPK
	/4UgHMAbyqwATV0SaPa/V5uD3F20/l6pqm2dbIdoqJoXfY/a42CQtLh0uTXNLc6K+114oQ0uUb2
	2UD/GD7t0NQl+38cz8TEaFqSwfLezRrMWm3clpzr/dRGPhHmaBF1STCnZlTAibQ7o9dtJD0cBfX
	XTVbr1NKYn1o8qR8rTfPTwqVC2tPLUvLPSR3S1z13fzDCu9SYPNMoNh1lM/YTdU4zumwVj4VqPA
	qlbL0O9hQ1QcxWYeRkMfxC7Fs0N4XS8Se24CHENTTGqTw6b2TUXxzA0lu+CYC1OOFbXuH498C1L
	SLP5fqhWPNDk4WJmi+xsYNFVrsI7owxw8ERI=
X-Received: by 2002:a05:600c:4747:b0:4bd:8348:62ab with SMTP id 5b1f17b1804b1-4bdcf8c089emr305372915e9.34.1798441469141;
        Sun, 27 Dec 2026 23:04:29 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.54.245])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc9667de5sm354616215e9.3.2026.12.27.23.04.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:04:28 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: maz@kernel.org,
	Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev
Cc: Haseeb Ashraf <haseeb.ashraf@siemens.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Quentin Perret <qperret@google.com>,
	Mark Rutland <mark.rutland@arm.com>,
	D Scott Phillips <scott@os.amperecomputing.com>,
	Zaid Alali <zaidal@os.amperecomputing.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Sean Christopherson <seanjc@google.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-doc@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v2 0/5] KVM: arm64: Work around AmpereOne timer erratum AC04_CPU_14
Date: Mon, 28 Dec 2026 12:04:11 +0500
Message-ID: <cover.1798440271.git.haseeb.ashraf@siemens.com>
X-Mailer: git-send-email 2.43.0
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

From: Haseeb Ashraf <haseeb.ashraf@siemens.com>

AmpereOne AC04 and AC04_1 r0p0 are affected by erratum AC04_CPU_14:
when a timer compare value is at least 2^63 counts away from the
counter, the timer condition can be inverted. An enabled virtual timer
with CVAL set to all ones can therefore assert ISTATUS and deliver an
interrupt that does not clear, which can leave the guest stalled. Such
a CVAL is a valid deadline that any guest may program, and the
architecture requires that the timer does not fire before it.

On affected CPUs with FEAT_ECV, KVM traps the timer-register accesses
and retains the guest's architectural CVAL in vCPU state. It derives
ISTATUS from the guest CVAL and counter, and programs hardware with a
CVAL no more than 2^63 - 1 counts ahead (or the current counter for an
expired timer). The hardware value is recalculated on vCPU load and
timer-register access. If FEAT_ECV is missing, KVM warns and leaves
guest timers affected.

Patch 1 makes the conversion of far-away cycle deadlines to nanoseconds
overflow-safe, including for the background timer used when a vCPU
blocks. Patch 2 adds erratum detection and the workaround for VHE and
nVHE. Patch 3 handles protected guests, whose timer state stays in EL2.
Patches 4 and 5 add KUnit tests for the two helpers and a selftest for
deadlines 2^63 counts ahead.

Testing
=======

The problem was first seen on AmpereOne with QNX as an L1 guest
hypervisor and as an L2 guest: both stalled on a timer interrupt that
never cleared. Both stalls reproduce without this series and are
resolved with it.

Under QEMU TCG, with a test-only CPU property that makes the generic
timers compare signed, as the erratum does, and the AmpereOne MIDR:

 - Without the series, the existing arch_timer_edge_cases test fails in
   VHE and protected mode.
 - With the series, the KUnit tests and the timer selftests pass in the
   default VHE mode and with kvm-arm.mode=nested, nvhe and protected
   (nVHE and hVHE). An out-of-tree test of a protected guest waiting in
   WFI for its virtual timer passes as well.
 - With correct timers (AmpereOne MIDR only, or a stock CPU) the same
   tests pass, and the workaround is enabled only for the AmpereOne
   MIDR.

The QEMU change and the protected-guest test are available on request.

The series is based on Linux 7.4.

Changes since v1:

 - Add a Fixes tag to the cycle-to-nanosecond conversion fix.
 - Remove the AArch32 virtual timer register additions and correct the
   hardware CVAL translation when the CNTVOFF workaround is active.
 - Handle the virtual timer accesses of protected guests in EL2 rather
   than forwarding them to the host, in a separate patch.
 - Require KUNIT=y and make the KUnit tests table-driven boundary
   checks.
 - Replace the far-deadline and nested selftests with one short check
   in arch_timer_edge_cases that does not wait.
 - Update the testing results.

Haseeb Ashraf (5):
  KVM: arm64: timer: Make the cycles to ns conversion overflow safe
  KVM: arm64: Work around AmpereOne timer erratum AC04_CPU_14
  KVM: arm64: pkvm: Handle the protected vtimer in EL2
  KVM: arm64: timer: Add KUnit tests for timer helpers
  KVM: selftests: arm64: Test timer deadlines 2^63 counts ahead

 Documentation/arch/arm64/silicon-errata.rst   |   2 +
 arch/arm64/Kconfig                            |  21 +++
 arch/arm64/kernel/cpu_errata.c                |  15 ++
 arch/arm64/kvm/Kconfig                        |  12 ++
 arch/arm64/kvm/arch_timer.c                   | 167 ++++++++++++++++--
 arch/arm64/kvm/hyp/nvhe/hyp-main.c            |  10 +-
 arch/arm64/kvm/hyp/nvhe/sys_regs.c            |  62 +++++++
 arch/arm64/kvm/hyp/nvhe/timer-sr.c            |   4 +
 arch/arm64/kvm/hyp/vhe/switch.c               |  11 ++
 arch/arm64/tools/cpucaps                      |   1 +
 include/kvm/arm_arch_timer.h                  |  33 +++-
 .../kvm/arm64/arch_timer_edge_cases.c         |  48 +++++
 12 files changed, 368 insertions(+), 18 deletions(-)

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.43.0

