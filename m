Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.85
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227167;
	b=FHjGYG/EmwuqUB4AkY1MrLEnots5MvvtAJjD5vomG//KPFwZCyBcn9yrIoz6PfBR0z3C
	 dBPULgT5BMsKvgzP4w6vgeXeavhIeVT/MKqQka1Iba7kyMCdwPurC2Kiy9qeSThJHoiLu
	 LCYtr313KsWS8xQaNxOXRk2ptRz0emv8iG4FiDFTinyBZcgLzuic/Ue3DplM9FlpBAuLf
	 Ap1AwkwRhboAGqWFss+i2m1N0GGC/3Q7b1mgcgJk6J4BvOSTMGkLt30Nhhbkz4lgoEcUL
	 FXenKLz7hq2V5gHpvXAn6hJt0HmtUM7OEafSFhQYYKZ2Vz4djWucwnDZC/1Y+ZrCVjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227167;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oIgxacwAGmtWTYCR9qxVcJEMJzcgdvkT+1PEdBZSKaM=;
	b=Pjm7g1zU4t5gYWBkMCv88YjNyDNyeKV33NTdY4x3v5AtmaGjHsf6aZEMJpxPEBconRY0
	 dEUQPxmNYAAV21ESkIcGgvG5euMRjIlL8CoU22RAcDhs1P/DG4D9s95wAg7RwJMw6w5lh
	 eKtnMZqO4wUGOkC/3eA5x0jEOHwAan2smFanIbZ+HlEH6BAgTWc0zvdQ4lLewUdjLNada
	 6lCnDh7wJbNrEl1aV4Fj8VwMmORhSchxnLvA34g/Ve9GCwU42PtOGoTgtgC9G4YAShShS
	 GEgDrvBMbIirqz1WHfL8Fas1Wwlru6hMMSY2DwhnU2RqtW1m+yKlWxXSvLDygNb9hFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bYDp2hRm;
	arc=none smtp.remote-ip=95.215.58.85
Received: from mta1.migadu.com (out-85.mta1.migadu.com [95.215.58.85])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59C73606A322
	for <kvmarm@lists.linux.dev>; Wed,  2 Dec 2026 15:59:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59C73606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bYDp2hRm
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=80T1LCzR+368Evq5YDbRZzkgPYo+JwYzZyhqN/OzyEg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796227164; v=1; x=1796831964;
 b=bYDp2hRm7wcKJk1BIuH+JIT/qt4yxTx96Wilek+Jn4M9YbbDZ4jdUCcKq0klpzmHM8KjpSTn
 lhtrS7clGDalNKhYlf2jNkSOCret3h+kKH7EEyG80Vx2XOroehFIENYHapMW9sWt3G4KZObmst6
 UcTYlGvB+nuCVMjpaZmJFe6o=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by mta11.migadu.com with ESMTPS id beed2d20b870ac93;
	Wed, 02 Dec 2026 15:59:24 +0000
X-Mizu-Trace-ID: beed2d20b870ac93
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: Leonardo Bras <leo.bras@arm.com>
Cc: Usama Arif <usama.arif@linux.dev>,
	ljs@kernel.org,
	maz@kernel.org,
	oupton@kernel.org,
	fuad.tabba@linux.dev,
	joey.gouly@arm.com,
	seiden@linux.ibm.com,
	suzuki.poulose@arm.com,
	yuzenghui@huawei.com,
	catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	riel@surriel.com,
	shakeel.butt@linux.dev,
	kernel-team@meta.com,
	rkeilty@meta.com,
	atish.patra@linux.dev,
	dgreid@meta.com
Subject: Re: [PATCH v2] KVM: arm64: Size the stage-2 memcache from kvm_mmu_cache_min_pages()
Date: Wed,  2 Dec 2026 07:59:06 -0800
Message-ID: <20261202155915.2539852-1-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <aw8PvUkTjrYv5dlq@LeoBrasDK>
References: 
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

On Tue,  1 Dec 2026 18:19:42 +0000 Leonardo Bras <leo.bras@arm.com> wrote:

> On Tue, Dec 01, 2026 at 12:46:22PM +0000, Leonardo Bras wrote:
> > On Mon, Nov 30, 2026 at 08:05:32PM +0000, Usama Arif wrote:
> [...]
> > > >> I tried your MULTIPLIER * min_pages version under QEMU with
> > > >> kvm-arm.mode=nested: 4K pages, an IPA limit of 52 bits, and a 40-bit
> > > >> IPA VM whose L1 runs an L2. In all six runs, across two tests, L2's
> > > >> first fault that needs a refill hits that WARN_ON_ONCE() and KVM_RUN
> > > >> fails with EIO.
> > > > 
> > > > Out of curiosity, is it fully KVM, or are you using QEMU to emulate a 
> > > > 4k-pagesize host?
> > > 
> > > 
> > > QEMU emulates the host. I don't have hardware with FEAT_NV2, so L0 is a
> > > 4K kernel booted with kvm-arm.mode=nested in qemu-system-aarch64 with
> > > TCG (-cpu max, virtualization=on). Only the NV tests ran that way,
> > > the numbers above are from the Grace host.
> > > 
> > 
> > Ah, I see your point.
> > The issue is that QEMU TCG is not really great for gathering performance 
> > numbers :(
> > 
> > I can try running the tests for you in a NV2-enabled machine, if that's ok 
> > :)
> > 
> 
> Humm, but again, why do you need NV2? That path is tested on both 
> user_mem_abort and gmem_abort, it could easily be tested by replacing the 
> host kernel.
> 
> Do you have any limitation replacing the host kernel?
> 

(Replying here instead of the previous email for this part of the thread.)

Ah no limitation, and all the numbers are from a patched host kernel on
the Grace host. Only the NV tests ran under TCG, and they only check
for warnings. None of the performance numbers are from TCG.

It's the same code, but only with NV does the vCPU's memcache also
feed shadow stage-2s, which can be deeper than the VM's own stage-2.
That's why a multiple of the VM's kvm_mmu_cache_min_pages() hits the
WARN_ON_ONCE() with NV. IMO performance numbers are needed
from NV for this, but if they are, could you help as I dont have
hardware for it.

Thanks!
Usama

> Thanks!
> Leo
> 
