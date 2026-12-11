Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796982100;
	b=a5Fl8xd+LqLV5AWaqXSUpLRvFrwM9sXGfRXPSh7dL6hpdZ0mL4A2Jz1DYTRI/Hf0lDOn
	 mifnKVgoQGyIiyMTT+FQMVmhfwo66SYaAVT2ftBNz280BKi+xW9BXBbt/A743GW0pzIc8
	 g99vSn16kyySpgDDlWs6eVle2FxfjtLHXdgZuq4heJ/JOcGulg86Up5vIxWxg3DVGeKaA
	 yVcwHqr9Ah4s+5vmseXhN9WfD28qVe0b+dKdlemrRT1pZZ0nUdhZxaaajci4NVWyGPU/P
	 TDJKOELEWjeqDmFP4A2A8qygXNm5lYQr6Z3ZeT84ryWBP5Q0LWv/90Gzep9z/3hWXUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982100;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=PO6e71YHeReKCvJ2Vzgtp8qNTBPUFzTt5GsGw9yXD7Y=;
	b=1kbxI6YGEu4PivRzQDgmLMtoKCIGwwiQgByRl5+3akmQFiEUb+uhrrk/alPiMvveZ4WS
	 cVS2nu9XJBDsWLZORX+x6mo/NqB0VdQ27E3DfvpWIVcBYI9z/WtebgUgzusPXhhef9qOX
	 n3M4gWlDchIqTke+kR9TCUmbUgNhm7N2SfTswE0oKxTWKqyrXtq0CbtqD2o2bXESIQtWh
	 ZL9P02b7vza9swI98gGyNP4Di/r/XICRG71irCOwe3FPw4HXkHwPCe92HnG22MWlt+aHQ
	 iIDi8rkjzD1D6tayKqhkvQxyaH3GKDCHNeF262IiH9BRhCo20IcR3DJ+PY5WZs6AU3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oqjvNzTh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96AAC606A6A9
	for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 09:41:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oqjvNzTh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796982100;
	b=riJSHyq3Is9X272F7fuq+pQJ6uuCYQeT1eZfzpYv9EELtD+5qLEA6Rd+wUkmlhNE7Eaj
	 DpQhWRumKR9tdje5hSqEXo2pj3baBuhtDcv3IUhZaq2MTygCHMHFPltbAv/juGcK3MCKd
	 o/7LLRiJVYqyc1AuxLyOcLzzXQ6tVoy+0CnNwSSwgARzKAuM1hAvc0SIaKbtldCVjVal5
	 cxJTzCNNsMKC3V/FJovJmZBTnaBX4pkt2JdyS/EWh15oXJPwKKJLYMrd0cZ/nNqNOl5Zc
	 WgWU+XklUCFn8uRznNU89co4RdBcwmM+qA3TAdjw7R8Olk7x+Gxu+qk28gCGTgwG/1A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796982100;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=PO6e71YHeReKCvJ2Vzgtp8qNTBPUFzTt5GsGw9yXD7Y=;
	b=oM3/bhLBJo+GxePSF/us/wGtNjHaDLvTyRymW1GmIqfnQzFwe5B7zZZ8TOjx145nz7gA
	 8t1BWZ+4S+DsKlJhtKK0W3LGTKLwROR5A1QtqOh0UUmxsw0I6dwvWoDU+lcUY9PNtT53x
	 xsEyvz9v0PGIjlOdjI673XKNuPorOZQlsmNShRThP0woGwtLlm8uQiimp07bhElVf08w2
	 6AHQW75rSue6l+86zz59Tw1eUmYA0nJHfxegF8VvvSOC8v2s1cJTjI5tj/X5th+CGGzJD
	 2or8SdQuc1ywT/404839oFMdlVcMYDtT7LKQ4G6sBvg3w6GaoDldH6NEfcC4rfZpNdA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5DB791F00A12;
	Fri, 11 Dec 2026 09:41:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796982100;
	bh=PO6e71YHeReKCvJ2Vzgtp8qNTBPUFzTt5GsGw9yXD7Y=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=oqjvNzThG0xSrkTxAW0hbnoGNBy9LUN82JwUOu/mMAsJZ6XrsbNgRSaguwOEwjmHF
	 sk6JO2HDLBV+ZTWO733VdSsTl3rn6HRplE8Z0j392IsGuX27Acw3hJQd+QZd43lRY2
	 +aIMZVGuktcLaz5bIVXRsqpwmA19pTKghx1NZfyCng58J2PdgZUrYG/mHDD1uvfJg1
	 YC8+Qn4Q7aEnDpjdWUHGSheZ875P5OFUyGGdMoHfByPsngyH4rNzwnMGTXB4/6pmKa
	 7QXkFVxeZk2HBAL62kEIN4K2Apk8Nj4gBNQ4aGD4XiDpJaIBqr41zZqen6gM8szXpR
	 q55m81NIXhxcA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id ADA4B52762;
	Fri, 11 Dec 2026 09:41:36 +0000 (UTC)
From: Yuyi Hu via B4 Relay <devnull+guyues111.gmail.com@kernel.org>
Subject: [PATCH 0/2] KVM: arm64: PMU: Fix the sample period for guest
 counter overflows
Date: Fri, 11 Dec 2026 18:41:28 +0900
Message-Id: <20261211-pmu-overflow-period-v1-0-2e2438774a54@gmail.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrB1wplLFq5QujBl1pDUhqbYg3
 t1Yl2/x/wZRgkqEJtsgyKpR3ZxAeQbd2M6DoNpk4ILvxETo3wu6VUL/cl/0KXYWrbm1XJmaLZW
 QSh+k19//+nhejouZpPucK9j3AxKuLZB3AAAA
X-Change-ID: 20261211-pmu-overflow-period-db3a27b82d14
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Andrew Jones <andrew.jones@linux.dev>
Cc: linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 Yuyi Hu <guyues111@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796982096; l=3156;
 i=guyues111@gmail.com; s=20261211; h=from:subject:message-id;
 bh=QrGWWl0zok/npm2bigxcK9a4lQJQ1RSqOYpq6lKKThc=;
 b=qVyURrSxybYaJ0xOJijFOxr6FFNVQOuNWTIZjUjjYfNHomq1T11pkxcIzK257Dl5OYk8lnNsM
 XhGNPSLv4DHCcNCK48HTjwMaSVE+gI1PASMmmXUkXpOGV7xdHAyFslW
X-Developer-Key: i=guyues111@gmail.com; a=ed25519;
 pk=4g/cWI3zaAWPXmamefl6B0wJdTdO2BHjA700ehnOal8=
X-Endpoint-Received: by B4 Relay for guyues111@gmail.com/20261211 with
 auth_id=1836
X-Original-From: Yuyi Hu <guyues111@gmail.com>
Reply-To: guyues111@gmail.com

KVM backs each guest PMU counter with a host perf event whose sample
period is the number of events left until the guest counter overflows.
That period is wrong in two cases:

- For a counter with 32bit overflow whose low 32 bits are 0,
  compute_period() returns 0. A perf event with a zero sample period
  is a counting event, and perf never calls KVM's overflow handler for
  it, so the guest never sees the overflow.

- On overflow, kvm_pmu_perf_overflow() computes the next period from
  the perf event count alone, without the value the counter had when
  the event was created. Unless the counter started at 0, the next
  overflow is reported before the counter wraps.

Patch 1 makes compute_period() return 2^32 instead of 0, and patch 2
adds the saved counter value. Patch 1 comes first: with patch 2 alone,
an overflow handled exactly on the wrap would see a counter whose low
32 bits are 0 and get a zero period.

Testing
-------

Tested on an arm64 server with PMUv3p5, so the guest counters are
64bit, and with the PMU interrupt delivered as an NMI. The guest counts
CPU cycles on event counter 0 with PMCR_EL0.LP == 0, chains counter 1
to it, and polls PMOVSSET_EL0 with interrupts off:

  case                     v7.4-rc3                  v7.4-rc3 + series
  start at 0x80000000,     2nd overflow reported     both on wrap (5/5)
  take two overflows       at ~0x80000000, before
                           the wrap (6/6)
  start at 0               overflow never            on wrap (5/5)
                           reported (6/6)

vpmu_counter_access passes on both kernels.

Tracing kvm_pmu_perf_overflow() and armpmu_event_set_period() on
v7.4-rc3 shows the cause. For the counter started at 0x80000000, the
first overflow arrives with an event count of 0x80000053 and resets
sample_period to 0x7fffffad (-count) instead of 0xffffffad. For the
counter started at 0, the event is created with a sample period of 0,
arm_pmu programs it as a counting event, and kvm_pmu_perf_overflow() is
never called while the count goes past 2^32.

The guest test is not part of this series: it needs about 2^32 guest
cycles per case and relies on polling. Fuad's pending overflow test in
vpmu_counter_access [1] rewrites the counter before each overflow, so
it does not cover this case. I can extend that test once it lands, or
post the standalone one if preferred.

An LLM coding assistant was used during the investigation and to help
draft the patches, reproducer and commit messages. I reviewed
and revised all of it, and ran the tests above on real hardware.

[1] https://lore.kernel.org/r/20261204104911.2797512-1-fuad.tabba@linux.dev

---
Yuyi Hu (2):
      KVM: arm64: PMU: Never use a zero sample period for 32bit overflow
      KVM: arm64: PMU: Include the saved counter value in the overflow period

 arch/arm64/kvm/pmu-emul.c | 29 ++++++++++++++++++++++-------
 1 file changed, 22 insertions(+), 7 deletions(-)
---
base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
change-id: 20261211-pmu-overflow-period-db3a27b82d14

Best regards,
--  
Yuyi Hu <guyues111@gmail.com>


