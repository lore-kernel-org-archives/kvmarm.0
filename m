Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013370;
	b=wg8mhEqzXzhGc9qwJ/MO1YbTA7OiqCNxWavPn29gHSqgLHmjS7oj3MmXqeFp1w/LYyOi
	 5iOfuwFLrpe0tXEEyVyJ8c5QRr2yNrqfgQbJkVQzQ9GpKRJU4WFkdP/H30g1oFZb6B/9C
	 W7cRg6M8HqMreZU7MIg44Pvl2JLkQ51QSb/OZXYUd0SS68d7l+D541v5AXNzRKe+KulLx
	 +j8a/UJBFUSTdex+5/lDrJwrnLvPRQqfw/KMQS1yI8yyAPBKPQJCGb0W9NKPrywOnrdL6
	 6T07WNrxwtJQdQKKqzdsBNq88g4pIsQdcy4XmVriR/N1c8PeYRZhLHcU3bZK5TUFNyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=uCdvyckXulzNaJtXwZ+OpIpwvCEsre9WBMKXx3fHfOg=;
	b=WbZr3mR6OsK2fKVLYbdUcGmctpa3sECO0/QJZsZcKPVTiP8b7nkXPUw68ubH+q4yKDoO
	 3yHs9mTpATPnvX9eoCFQlC87j61JD1hQKapZPepMG6fiu7wQrFwFghCdKZJvrb+KfFI+4
	 AGaIiieOCBzIXAhKzQu7kI3US8N4Alzhk9e5coAChBDB+/wYnfN2skf9ojk3DO1pDhDt0
	 447ZJJpfdHqjqlf5MRkakHx0K3WclsTzqZO0bghK6UcIHXDv9Po2Nx/DpX2dXwnFotsxX
	 LlF9EafbT2RdZ4M6PEgDaC9NjiOb740we+K/vB/571EqH3ycTAVlwt62gMgWjXb1H2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o9kmecHp;
	arc=none smtp.remote-ip=209.85.160.69
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com [209.85.160.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 865AA60A5BC6
	for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 18:22:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 865AA60A5BC6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o9kmecHp
Received: by mail-oa1-f69.google.com with SMTP id 586e51a60fabf-4c89a0f0972so640422fac.3
        for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 10:22:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013368; x=1797618168; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uCdvyckXulzNaJtXwZ+OpIpwvCEsre9WBMKXx3fHfOg=;
        b=o9kmecHpaB54YHuVzb/+CgeGE/WU0quA8NPt9t4npuGboRrYBIn4q+PkjlerpyGk11
         aYcaC8NYB95fG22MffU7xxa1dZBXUixzOSomQFLhq25QL9KuMvMtKSMkisIbewH4+4xX
         Pk50YZCVbTSU4MOVuKM0jk0/yI011b2phTljgkIERgQ1X7Uw+YSaAklXDZ8NWR+8rwbI
         NJrBWBXfKbqZZW57v2hZPc7wWvbcVI58Hhfd5RBWrrhQ539H3b2xP6IluLqAbFueSJEW
         kDF4i0g6gp2inWe4TW1yVyB5vag5LHTGrrPGwTXbxVj1D8iDPXMgFH77gptyQJGRzeG0
         nXIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013368; x=1797618168;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uCdvyckXulzNaJtXwZ+OpIpwvCEsre9WBMKXx3fHfOg=;
        b=YGxGhI+IBIUGIVtYurRdP0DyehSiYbuanER5tatlHTSRGmqrotszjOMzFacShZsPxf
         3Z9Fauracwok8dn3UN45Fv8z6lQvL66IeWU+k308hFJCao4qepokz66hp0ZdluLbLjsr
         lXO45OLgv9P7OOCtEc1DvzwMB+ruNgtmdGFkHUw7ENJ71XYn+xd/XeIpnOHUiadxMZXL
         i9iTdwXr1UmPEBkT1S5DDxYDpE8spr02T0xRiymTyMqWUE48D/2kWrIXsocmNTpOB/q+
         77UUdUKUoXvmXBs5BV5mvtSKzrNDZ1H4LTgZPKy/RJMVgCsOPjjQYzGb6VJgIOKz3MLC
         co4w==
X-Forwarded-Encrypted: i=1; AL+hErHpI6YjKKveTOCIKi5sgDWj5O4dQMvJrKzRDtZRPGXAlchh+qljbAUUNkBsyWahnu3qODkW1ek=@lists.linux.dev
X-Gm-Message-State: APuU4Z8D2hYstPxTiz0e88eqAWIOG6yzGTDHfQkKUw0+UcmOIJzED7xo
	wNy3NKh1B2L0k12ihmsOo6kYPoFE+pjFZvGFOr9k0f/mPalqgq7VQYhrqWWd+c08qDU2tjrD6DX
	mt9nMKTfb5XUJJoPmTcFRg9VDig==
X-Received: from jagi16-n2.prod.google.com ([2002:a05:6639:50:20b0:624:4bba:8ade])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:f07:b0:57f:daa:9b70 with SMTP id 5614622812f47-57fc62bc0c5mr4102304b6e.26.1797013368337;
 Fri, 11 Dec 2026 10:22:48 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:16 +0000
In-Reply-To: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211182238.2460233-10-coltonlewis@google.com>
Subject: [PATCH v11 09/31] perf: arm_pmuv3: Allocate counter indices from high
 to low
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Jonathan Corbet <corbet@lwn.net>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Colton Lewis <coltonlewis@google.com>
Content-Type: text/plain; charset="UTF-8"

MDCR_EL2.HPMN assigns low-index general-purpose counters (0..HPMN-1) to
the guest and high-index counters (HPMN..N-1) to the host. Allocate host
event counters from high index to low index to minimize collisions with
guest counter partitions and avoid rescheduling host perf events on vCPU
load when enough upper counters are free.

When allocating a 64-bit chained pair (even counter idx - 1 paired with
odd counter idx), verify that both idx and idx - 1 are present in
cpuc->cntr_mask so an odd HPMN boundary cannot allocate a guest-owned
even counter as the lower half of a host chained event.

Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 drivers/perf/arm_pmuv3.c | 25 ++++++++++++++++---------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
index 9ce915754b0a5..667ce27d2347c 100644
--- a/drivers/perf/arm_pmuv3.c
+++ b/drivers/perf/arm_pmuv3.c
@@ -957,10 +957,12 @@ static int armv8pmu_get_single_idx(struct pmu_hw_events *cpuc)
 {
 	int idx;
 
-	for_each_set_bit(idx, cpuc->cntr_mask, ARMV8_PMU_MAX_GENERAL_COUNTERS) {
-		if (!test_and_set_bit(idx, cpuc->used_mask))
+	for (idx = ARMV8_PMU_MAX_GENERAL_COUNTERS - 1; idx >= 0; idx--) {
+		if (test_bit(idx, cpuc->cntr_mask) &&
+		    !test_and_set_bit(idx, cpuc->used_mask))
 			return idx;
 	}
+
 	return -EAGAIN;
 }
 
@@ -972,17 +974,22 @@ static int armv8pmu_get_chain_idx(struct pmu_hw_events *cpuc)
 	 * Chaining requires two consecutive event counters, where
 	 * the lower idx must be even.
 	 */
-	for_each_set_bit(idx, cpuc->cntr_mask, ARMV8_PMU_MAX_GENERAL_COUNTERS) {
+	for (idx = ARMV8_PMU_MAX_GENERAL_COUNTERS - 1; idx >= 0; idx--) {
 		if (!(idx & 0x1))
 			continue;
-		if (!test_and_set_bit(idx, cpuc->used_mask)) {
-			/* Check if the preceding even counter is available */
-			if (!test_and_set_bit(idx - 1, cpuc->used_mask))
-				return idx;
-			/* Release the Odd counter */
-			clear_bit(idx, cpuc->used_mask);
+
+		if (test_bit(idx, cpuc->cntr_mask) &&
+		    test_bit(idx - 1, cpuc->cntr_mask)) {
+			if (!test_and_set_bit(idx, cpuc->used_mask)) {
+				/* Check if the preceding even counter is available */
+				if (!test_and_set_bit(idx - 1, cpuc->used_mask))
+					return idx;
+				/* Release the Odd counter */
+				clear_bit(idx, cpuc->used_mask);
+			}
 		}
 	}
+
 	return -EAGAIN;
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

